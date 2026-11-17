From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.aiscot: remove package
Date: Tue, 17 Nov 2026 05:43:16 +0000
Message-ID: <589337.patch.23d0909d7fe4@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337/commits/23d0909d7fe46e26991e20f9ae815876fe9e5449
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source is no longer available
---
 .../python-modules/aiscot/default.nix         | 38 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiscot/default.nix

diff --git a/pkgs/development/python-modules/aiscot/default.nix b/pkgs/development/python-modules/aiscot/default.nix
deleted file mode 100644
index a1df69929e68..000000000000
--- a/pkgs/development/python-modules/aiscot/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pytestCheckHook,
-  pytak,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "aiscot";
-  version = "7.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "snstac";
-    repo = "aiscot";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BZwDKVyF0AJVCq3YrMiX0PQjfpGMTBpTsQzqXGDBo8M=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pytak ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "aiscot" ];
-
-  meta = {
-    description = "Display Ships in TAK - AIS to TAK Gateway";
-    homepage = "https://github.com/snstac/aiscot";
-    changelog = "https://github.com/snstac/aiscot/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d760c296947e..2022fdec8397 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -87,6 +87,7 @@ mapAliases {
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
   aioxmpp = throw "'aioxmpp' was removed because it depends on aiosasl, which is abandoned and does not work on modern Python versions."; # Added 2026-06-28
+  aiscot = throw "'aiscot' was removed because its source is unavailable"; # added 2026-11-27
   albumentations = throw "'albumentations' was removed because it is unmaintained since 2025. You may now use albumentationsx"; # added 2026-07-18
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..4ff04c7aabe7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -674,8 +674,6 @@ self: super: with self; {
 
   airtouch5py = callPackage ../development/python-modules/airtouch5py { };
 
-  aiscot = callPackage ../development/python-modules/aiscot { };
-
   aistore = callPackage ../development/python-modules/aistore { };
 
   aistudio-sdk = callPackage ../development/python-modules/aistudio-sdk { };
