From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/49] grafana-alloy: move NIX_CFLAGS_COMPILE and others into env for structuredAttrs
Date: Fri, 30 Jan 2026 22:11:08 +0000
Message-ID: <485484.patch.507c5e3beccb@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484/commits/507c5e3beccbf01063bac040c97cd12036e1183a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also split checkFlags for structuredAttrs
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index b2b3f4a553a5..d380045183f0 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -55,7 +55,15 @@ buildGoModule (finalAttrs: rec {
   ]
   ++ lib.optionals useLLD [ lld ];
 
-  env = lib.optionalAttrs useLLD { NIX_CFLAGS_LINK = "-fuse-ld=lld"; };
+  env =
+    lib.optionalAttrs useLLD {
+      NIX_CFLAGS_LINK = "-fuse-ld=lld";
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.isLinux) {
+      # uses go-systemd, which uses libsystemd headers
+      # https://github.com/coreos/go-systemd/issues/351
+      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemd}/include";
+    };
 
   ldflags =
     let
@@ -87,15 +95,11 @@ buildGoModule (finalAttrs: rec {
     "."
   ];
 
-  # uses go-systemd, which uses libsystemd headers
-  # https://github.com/coreos/go-systemd/issues/351
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.isLinux [
-    "-I${lib.getDev systemd}/include"
-  ];
-
   checkFlags = [
-    "-tags nonetwork" # disable network tests
-    "-tags nodocker" # disable docker tests
+    "-tags"
+    "nonetwork" # disable network tests
+    "-tags"
+    "nodocker" # disable docker tests
   ];
 
   # go-systemd uses libsystemd under the hood, which does dlopen(libsystemd) at
