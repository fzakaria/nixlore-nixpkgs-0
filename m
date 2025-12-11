From: "Avimitin" <dev@avimit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jextract-21: lock llvm to 20 and update jextract to latest JDK21 commit
Date: Thu, 11 Dec 2025 09:00:28 +0000
Message-ID: <469841.patch.e7d7fde8df90@nixpkgs.nixlore.dev>
In-Reply-To: <469841@nixpkgs.nixlore.dev>
References: <469841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469841/commits/e7d7fde8df909d9eda213ded57c63dd4ab8acea0
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jextract-21/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jextract-21/package.nix b/pkgs/by-name/je/jextract-21/package.nix
index ee87170a7011..bda3984fdcb6 100644
--- a/pkgs/by-name/je/jextract-21/package.nix
+++ b/pkgs/by-name/je/jextract-21/package.nix
@@ -5,18 +5,18 @@
   makeBinaryWrapper,
   gradle,
   jdk21,
-  llvmPackages,
+  llvmPackages_20, # LLVM 21 have breaking change will cause check fail
 }:
 
 stdenv.mkDerivation {
   pname = "jextract";
-  version = "unstable-2023-11-27";
+  version = "unstable-2024-02-14";
 
   src = fetchFromGitHub {
     owner = "openjdk";
     repo = "jextract";
-    rev = "8730fcf05c229d035b0db52ee6bd82622e9d03e9"; # Update jextract 21 with latest fixes
-    hash = "sha256-Wct/yx5C0EjDtDyXNYDH5LRmrfq7islXbPVIGBR6x5Y=";
+    rev = "0f87c6cdd5d63a7148deb38e16ed4de1306a4573"; # Update jextract 21 with latest fixes
+    hash = "sha256-Bji7I6LNMs70drGo5+75OClCrxhOsoLV2V7Wdct6494=";
   };
 
   nativeBuildInputs = [
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   ];
 
   gradleFlags = [
-    "-Pllvm_home=${lib.getLib llvmPackages.libclang}"
+    "-Pllvm_home=${lib.getLib llvmPackages_20.libclang}"
     "-Pjdk21_home=${jdk21}"
   ];
 
