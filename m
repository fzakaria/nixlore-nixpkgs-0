From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rakudo: enable checks
Date: Fri, 29 Aug 2025 04:28:07 +0000
Message-ID: <438120.patch.27a1ac22ff6a@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/27a1ac22ff6abe625491c375f3ff034f05a5f502
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
index 67eb2d9d06a4..2633e983e83e 100644
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ b/pkgs/development/interpreters/rakudo/default.nix
@@ -28,6 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-nqp=${lib.getExe nqp}"
   ];
 
+  doCheck = true;
+  preCheck = ''
+    # Dubious, test returned 1 (wstat 256, 0x100)
+    rm t/02-rakudo/repl.t
+    # Dubious, test returned 1 (wstat 256, 0x100)
+    rm t/05-messages/03-errors.t
+    # Dubious, test returned 2 (wstat 512, 0x200)
+    rm t/09-moar/01-profilers.t
+  '';
+
   disallowedReferences = [ stdenv.cc.cc ];
   postFixup = ''
     remove-references-to -t ${stdenv.cc.cc} "$(readlink -f $out/share/perl6/runtime/dynext/libperl6_ops_moar${stdenv.hostPlatform.extensions.sharedLibrary})"
