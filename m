From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] python3Packages.python-broadlink: drop
Date: Fri, 16 Oct 2026 21:01:55 +0000
Message-ID: <574983.patch.ff5d9ea82303@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/ff5d9ea82303dfb298daca11fdb08026cb14b765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-broadlink/default.nix              | 47 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-broadlink/default.nix

diff --git a/pkgs/development/python-modules/python-broadlink/default.nix b/pkgs/development/python-modules/python-broadlink/default.nix
deleted file mode 100644
index dfc16e0ccfa7..000000000000
--- a/pkgs/development/python-modules/python-broadlink/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  cryptography,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python-broadlink";
-  version = "1.0.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DAB-LABS";
-    repo = "python-broadlink";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-d9ylgwumvOOLWVtMYMd38TTYFgH8ljaqbwZsjPwMBJ8=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    cryptography
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "broadlink"
-  ];
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Python module for controlling Broadlink RM2/3 (Pro) remote controls, A1 sensor platforms and SP2/3 smartplugs";
-    homepage = "https://github.com/DAB-LABS/python-broadlink";
-    changelog = "https://github.com/DAB-LABS/python-broadlink/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3feb7a3a921b..83c3e7f4118a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -622,6 +622,7 @@ mapAliases {
   pytestrunner = throw "'pytestrunner' has been renamed to/replaced by 'pytest-runner'"; # Converted to throw 2025-10-29
   python-aodhclient = aodhclient; # added 2026-07-28
   python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
+  python-broadlink = throw "python-broadlink was removed because Home Assistant switched to broadlink-async"; # added 2025-07-03
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant dropped the integration"; # Added 2026-06-04
   python-djvulibre = djvulibre-python; # Added 2026-08-07
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e9bf9956516..61afc812005a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16894,8 +16894,6 @@ self: super: with self; {
 
   python-box = callPackage ../development/python-modules/python-box { };
 
-  python-broadlink = callPackage ../development/python-modules/python-broadlink { };
-
   python-bsblan = callPackage ../development/python-modules/python-bsblan { };
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
