From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/76] python3Packages.enocean: drop
Date: Mon, 30 Mar 2026 05:27:04 +0000
Message-ID: <504899.patch.5d1798d05e61@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/5d1798d05e61a550c013785dabd4b405b94b711a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/enocean/default.nix        | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/enocean/default.nix

diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
deleted file mode 100644
index 1419e19605ad..000000000000
--- a/pkgs/development/python-modules/enocean/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch2,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  beautifulsoup4,
-  pyserial,
-
-  # tests
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "enocean";
-  version = "0.60.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "kipe";
-    repo = "enocean";
-    tag = version;
-    hash = "sha256-S62YvRP1bvEzzzMd/jMjIdHAZsUImF9EQhsrPPzebDE=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      name = "replace-nose-with-pytest.patch";
-      url = "https://github.com/kipe/enocean/commit/e5ca3b70f0920f129219c980ad549d7f3a4576de.patch";
-      hash = "sha256-cDBvI0I4W5YkGTpg+rKy08TUAmKlhKa/5+Muou9iArs=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  pythonRemoveDeps = [ "enum-compat" ];
-
-  dependencies = [
-    beautifulsoup4
-    pyserial
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [
-    "enocean.communicators"
-    "enocean.protocol.packet"
-    "enocean.utils"
-  ];
-
-  meta = {
-    changelog = "https://github.com/kipe/enocean/releases/tag/${version}";
-    description = "EnOcean serial protocol implementation";
-    mainProgram = "enocean_example.py";
-    homepage = "https://github.com/kipe/enocean";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 10b73bb70e85..a5e3bd84cc62 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -188,6 +188,7 @@ mapAliases {
   elegy = throw "elegy has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   email_validator = throw "'email_validator' has been renamed to/replaced by 'email-validator'"; # Converted to throw 2025-10-29
   embreex = throw "embreex has been removed, as it required embree2"; # added 2025-09-14
+  enocean = throw "'enocean' was removed because Home Assistant switched to 'enocean-async'"; # added 2026-03-31
   eris = throw "eris has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   et_xmlfile = throw "'et_xmlfile' has been renamed to/replaced by 'et-xmlfile'"; # Converted to throw 2025-10-29
   ev3dev2 = throw "'ev3dev2' has been renamed to/replaced by 'python-ev3dev2'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65ac102be9a4..4852e3db56f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5010,8 +5010,6 @@ self: super: with self; {
 
   enlighten = callPackage ../development/python-modules/enlighten { };
 
-  enocean = callPackage ../development/python-modules/enocean { };
-
   enocean-async = callPackage ../development/python-modules/enocean-async { };
 
   enochecker-core = callPackage ../development/python-modules/enochecker-core { };
