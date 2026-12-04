From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshadinglanguage: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 08:43:34 +0000
Message-ID: <597419.patch.68b2c0b26ecc@nixpkgs.nixlore.dev>
In-Reply-To: <597419@nixpkgs.nixlore.dev>
References: <597419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597419/commits/68b2c0b26ecc289b0a26a0fe79ca2807be60d0a1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshadinglanguage/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 713d05a6eccc..43d129d99e23 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Override defaults.
     (lib.cmakeFeature "LLVM_BC_GENERATOR" "${clang}/bin/clang++")
     (lib.cmakeFeature "LLVM_DIRECTORY" "${llvm}")
+    (lib.cmakeFeature "LLVM_CONFIG" "${lib.getDev llvm}/bin/llvm-config")
   ];
 
   postPatch = ''
@@ -52,10 +53,14 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/liboslexec/serialize-bc.bash
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     cmake
     flex
+    python3Packages.python
   ];
 
   buildInputs = [
