From: "ismay" <263015513+ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chore(kara): fix build dependencies
Date: Sat, 21 Feb 2026 15:23:14 +0000
Message-ID: <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
In-Reply-To: <492805@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805/commits/07b1a0c4078e69d5d715876b9ba1dc2a7558d03a
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kara/package.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index 6f09fe6392bd..1a0acbef7948 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   nix-update-script,
   kdePackages,
+  cmake,
+  qt6,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kara";
@@ -16,21 +18,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SqFEtz4X9ZbzA4hEgHLDIqhQE0kuB6ht5i1gyFeEHyM=";
   };
 
-  nativeBuildInputs = with pkgs; [
+  nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
     qt6.wrapQtAppsHook
   ];
 
-  buildInputs = with pkgs.kdePackages; [
-    libplasma
-    plasma-activities
-    plasma-workspace
-    kwin
-    kcoreaddons
-    kconfig
-    kpackage
-    kdeclarative
+  buildInputs = [
+    kdePackages.libplasma
+    kdePackages.plasma-activities
+    kdePackages.plasma-workspace
+    kdePackages.kwin
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.kpackage
+    kdePackages.kdeclarative
   ];
 
   cmakeFlags = [
