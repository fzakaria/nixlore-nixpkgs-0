From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] security-wrappers: build with -static-pie
Date: Thu, 10 Dec 2026 02:44:14 +0000
Message-ID: <600131.patch.c457657aa081@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/c457657aa0812d2d323202c7bc289553d8f2cc99
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a hack, but not that hacky. Until we get static-pie
enabled by default throughout nixpkgs, this is probably the one
place that matters most for typical nixos systems (although some would
rather see wrappers disappear entirely, but this is still an improvement
for most use-cases):

bin/security-wrapper: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), static-pie linked, not stripped
---
 nixos/modules/security/wrappers/wrapper.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 1d809ab6c9da..69b55e77fe0d 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   unsecvars,
   linuxHeaders,
@@ -28,8 +29,15 @@ stdenv.mkDerivation {
       ]
   );
   dontStrip = debug;
-  installPhase = ''
-    mkdir -p $out/bin
-    $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
-  '';
+  installPhase =
+    lib.optionalString (stdenv.hostPlatform.isStatic) ''
+      # Until something like https://github.com/NixOS/nixpkgs/pull/515233 is done,
+      # hack in static-pie for ASLR. -static is typically appended to in makeStaticBinaries
+      # adapter, so override it entirely.
+      export NIX_CFLAGS_LINK="-static-pie"
+    ''
+    + ''
+      mkdir -p $out/bin
+      $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
+    '';
 }
