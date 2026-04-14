From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tools: fix riscv64-linux build
Date: Tue, 14 Apr 2026 12:59:22 +0000
Message-ID: <509958.patch.1cbd87976c14@nixpkgs.nixlore.dev>
In-Reply-To: <509958@nixpkgs.nixlore.dev>
References: <509958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509958/commits/1cbd87976c146c7cf3800c2ae29709e2fa31f9ff
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-tools/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpm2-tools/package.nix b/pkgs/by-name/tp/tpm2-tools/package.nix
index 0e73b9beaa6c..0aacf1ca3c4e 100644
--- a/pkgs/by-name/tp/tpm2-tools/package.nix
+++ b/pkgs/by-name/tp/tpm2-tools/package.nix
@@ -11,6 +11,8 @@
   libuuid,
   abrmdSupport ? true,
   tpm2-abrmd ? null,
+  buildPackages,
+  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,9 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    pandoc
     pkg-config
     makeWrapper
+  ]
+  ++ lib.optionals enableManpages [
+    pandoc
   ];
   buildInputs = [
     curl
