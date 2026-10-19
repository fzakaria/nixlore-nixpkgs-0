From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirv-llvm-translator: add LLVM 23 support
Date: Mon, 19 Oct 2026 11:05:15 +0000
Message-ID: <575953.patch.e264b2b7a4cd@nixpkgs.nixlore.dev>
In-Reply-To: <575953@nixpkgs.nixlore.dev>
References: <575953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575953/commits/e264b2b7a4cd319ffb56b661e1d80d56e40b67f4
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 4fa49a4db564..79eeb1904a0e 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -16,6 +16,11 @@ let
   llvmMajor = lib.versions.major llvm.version;
 
   versions = {
+    "23" = rec {
+      version = "23.1.2";
+      rev = "v${version}";
+      hash = "sha256-V7AZ0e85ogfkFPMUBYqELQzHIsowM112PW4oHpzXU20=";
+    };
     "22" = rec {
       version = "22.1.3";
       rev = "v${version}";
@@ -107,7 +112,7 @@ stdenv.mkDerivation {
   '';
 
   passthru.tests = lib.genAttrs (lib.attrNames versions) (
-    version: pkgs.spirv-llvm-translator.override { llvm = pkgs."llvm_${version}"; }
+    version: pkgs.spirv-llvm-translator.override { llvm = pkgs."llvmPackages_${version}".llvm; }
   );
 
   meta = {
