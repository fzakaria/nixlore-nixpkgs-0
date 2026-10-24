From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: minor cleanup
Date: Sat, 24 Oct 2026 14:02:39 +0000
Message-ID: <578328.patch.0cc783d1c10c@nixpkgs.nixlore.dev>
In-Reply-To: <578328@nixpkgs.nixlore.dev>
References: <578328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578328/commits/0cc783d1c10c41427c449fe0d8f9306feca7a4d5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 99196b7a0d0c..dce53a2d5539 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -5,7 +5,6 @@
   cmake,
   ctestCheckHook,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   stdenv,
 
@@ -120,9 +119,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pEDYgI3AMTU+cekvRX7NNt5wddznydQSNuerswvEpsA=";
   };
 
-  patches = [
-  ];
-
   nativeBuildInputs = [
     cmake
     installShellFiles
@@ -168,7 +164,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   npmDepsHash = "sha256-hqYzdp1FwPhYkBP278fQXgY9NCKB6Q3P6Gko7BfP0m0=";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src patches;
+    inherit (finalAttrs) src;
+    patches = finalAttrs.patches or [ ];
     preBuild = ''
       pushd ${finalAttrs.npmRoot}
     '';
