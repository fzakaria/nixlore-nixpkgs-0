From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monkeytype: drop
Date: Sun, 19 Apr 2026 11:50:46 +0000
Message-ID: <511372.patch.db4494b66d78@nixpkgs.nixlore.dev>
In-Reply-To: <511372@nixpkgs.nixlore.dev>
References: <511372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511372/commits/db4494b66d787be72748f560e198db0d328a2558
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

monkeytype has seen no upstream activity since June 2025 [1], with the
last semantic code change dating back to December 2023 [2], and is
broken with Python 3.14 [3].

[1] https://github.com/Instagram/MonkeyType
[2] https://github.com/Instagram/MonkeyType/commit/22fbbb4428a69c9288c45b65c6213377e581851f
[3] https://hydra.nixos.org/build/324638302
---
 .../python-modules/monkeytype/default.nix     | 58 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 60 deletions(-)
 delete mode 100644 pkgs/development/python-modules/monkeytype/default.nix

diff --git a/pkgs/development/python-modules/monkeytype/default.nix b/pkgs/development/python-modules/monkeytype/default.nix
deleted file mode 100644
index 195e5e72f434..000000000000
--- a/pkgs/development/python-modules/monkeytype/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  libcst,
-  mypy-extensions,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "monkeytype";
-  version = "23.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Instagram";
-    repo = "MonkeyType";
-    tag = "v${version}";
-    hash = "sha256-DQ/3go53+0PQkhZcL2dX8MI/z4Iq7kTYd5EbacMNxT4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    libcst
-    mypy-extensions
-  ];
-
-  pythonImportsCheck = [
-    "monkeytype"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Disable broken tests
-    "test_excludes_site_packages"
-    "test_callee_throws_recovers"
-    "test_nested_callee_throws_recovers"
-    "test_caller_handles_callee_exception"
-    "test_generator_trace"
-    "test_return_none"
-    "test_access_property"
-  ];
-
-  meta = {
-    description = "Python library that generates static type annotations by collecting runtime types";
-    homepage = "https://github.com/Instagram/MonkeyType/";
-    changelog = "https://github.com/Instagram/MonkeyType/blob/${src.rev}/CHANGES.rst";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 070b98284fbf..e20c9c74911a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -338,6 +338,7 @@ mapAliases {
   mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
   modeled = "'modeled' has been removed because it is unmaintained"; # Added 2026-01-19
   monarchmoney = throw "'monarchmoney' has been renamed to/replaced by 'monarchmoneycommunity'"; # Added 2026-03-05
+  monkeytype = throw "'monkeytype' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   moretools = "'moretools' has been removed because it is unmaintained"; # Added 2026-01-19
   mpris-server = throw "mpris-server was removed because it is unused"; # added 2025-10-31
   msldap-bad = throw "'msldap-bad' has been renamed to/replaced by 'badldap'"; # added 2025-11-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2602606f955b..39d92165336e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10192,8 +10192,6 @@ self: super: with self; {
 
   monkeyhex = callPackage ../development/python-modules/monkeyhex { };
 
-  monkeytype = callPackage ../development/python-modules/monkeytype { };
-
   monosat = callPackage pkgs.monosat.python { };
 
   monotonic = callPackage ../development/python-modules/monotonic { };
