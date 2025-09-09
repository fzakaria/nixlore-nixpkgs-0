From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cereal_1_3_2: rename to cereal
Date: Tue, 09 Sep 2025 19:59:40 +0000
Message-ID: <441569.patch.21f0cb661f9a@nixpkgs.nixlore.dev>
In-Reply-To: <441569@nixpkgs.nixlore.dev>
References: <441569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441569/commits/21f0cb661f9a7a7967392aa720b0cbc981a18154
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cereal/package.nix       | 31 ++++++++++++++++++++++++
 pkgs/by-name/ce/cereal_1_3_2/package.nix | 31 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 --
 4 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ce/cereal/package.nix
 delete mode 100644 pkgs/by-name/ce/cereal_1_3_2/package.nix

diff --git a/pkgs/by-name/ce/cereal/package.nix b/pkgs/by-name/ce/cereal/package.nix
new file mode 100644
index 000000000000..eaf481144c2c
--- /dev/null
+++ b/pkgs/by-name/ce/cereal/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cereal";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "USCiLab";
+    repo = "cereal";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-HapnwM5oSNKuqoKm5x7+i2zt0sny8z8CePwobz1ITQs=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DJUST_INSTALL_CEREAL=yes" ];
+
+  meta = {
+    homepage = "https://uscilab.github.io/cereal/";
+    description = "Header-only C++11 serialization library";
+    changelog = "https://github.com/USCiLab/cereal/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ce/cereal_1_3_2/package.nix b/pkgs/by-name/ce/cereal_1_3_2/package.nix
deleted file mode 100644
index eaf481144c2c..000000000000
--- a/pkgs/by-name/ce/cereal_1_3_2/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cereal";
-  version = "1.3.2";
-
-  src = fetchFromGitHub {
-    owner = "USCiLab";
-    repo = "cereal";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-HapnwM5oSNKuqoKm5x7+i2zt0sny8z8CePwobz1ITQs=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DJUST_INSTALL_CEREAL=yes" ];
-
-  meta = {
-    homepage = "https://uscilab.github.io/cereal/";
-    description = "Header-only C++11 serialization library";
-    changelog = "https://github.com/USCiLab/cereal/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2962f2dd07af..a2d72fa8d76b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -596,6 +596,7 @@ mapAliases {
   cde = throw "'cde' has been removed as it is unmaintained and broken"; # Added 2025-05-17
   centerim = throw "centerim has been removed due to upstream disappearing"; # Added 2025-04-18
   cereal_1_3_0 = throw "cereal_1_3_0 has been removed as it was unused; use cereal intsead"; # Added 2025-09-12
+  cereal_1_3_2 = throw "cereal_1_3_2 is now the only version and has been renamed to cereal"; # Added 2025-09-12
   certmgr-selfsigned = certmgr; # Added 2023-11-30
   cgal_4 = throw "cgal_4 has been removed as it is obsolete use cgal instead"; # Added 2024-12-30
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1711d5ae246..e33049540d80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -326,8 +326,6 @@ with pkgs;
     practiceMod = true;
   };
 
-  cereal = cereal_1_3_2;
-
   chef-cli = callPackage ../tools/misc/chef-cli { };
 
   clang-uml = callPackage ../by-name/cl/clang-uml/package.nix {
