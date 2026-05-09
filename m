From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zebrafy: drop
Date: Sat, 09 May 2026 16:33:51 +0000
Message-ID: <518435.patch.9d713fcbfd2a@nixpkgs.nixlore.dev>
In-Reply-To: <518435@nixpkgs.nixlore.dev>
References: <518435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518435/commits/9d713fcbfd2a1aac011e876642316a4c7ce94aa0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zebrafy/default.nix        | 59 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 61 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zebrafy/default.nix

diff --git a/pkgs/development/python-modules/zebrafy/default.nix b/pkgs/development/python-modules/zebrafy/default.nix
deleted file mode 100644
index b68ac63bdd6f..000000000000
--- a/pkgs/development/python-modules/zebrafy/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  setuptools-scm,
-  pillow,
-  pypdfium2,
-  pytest-cov-stub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "zebrafy";
-  version = "1.2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "miikanissi";
-    repo = "zebrafy";
-    tag = version;
-    hash = "sha256-B8jrFQh5swDMfYjdMcY0Hh2VAzknDwarDKVAML6F2r4=";
-  };
-
-  patches = [
-    # fix compatibility with pypdfium2 5.x: https://github.com/miikanissi/zebrafy/pull/20
-    (fetchpatch {
-      url = "https://github.com/miikanissi/zebrafy/pull/20/commits/cc15c4a28d9e8aec022d22397ff752600b9ede52.patch";
-      hash = "sha256-KAjfKPqmTvfoQN7YPLayPyq2sueDASyU/lMCgLCl1RU=";
-    })
-  ];
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [
-    pillow
-    pypdfium2
-  ];
-
-  pythonImportsCheck = [ "zebrafy" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  meta = {
-    description = "Python library for converting PDF and images to and from Zebra Programming Language";
-    downloadPage = "https://github.com/miikanissi/zebrafy";
-    changelog = "https://github.com/miikanissi/zebrafy/releases/tag/${version}";
-    homepage = "https://zebrafy.readthedocs.io/en/latest/";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 56123b35c59b..1df0ada842b2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -636,6 +636,7 @@ mapAliases {
   z3 = throw "'z3' has been renamed to/replaced by 'z3-solver'"; # Converted to throw 2025-10-29
   zc-buildout221 = throw "'zc-buildout221' has been renamed to/replaced by 'zc-buildout'"; # Converted to throw 2025-10-29
   zc_lockfile = throw "'zc_lockfile' has been renamed to/replaced by 'zc-lockfile'"; # Converted to throw 2025-10-29
+  zebrafy = throw "'zebrafy' has been removed due to lack of upstream maintenance"; # Added 2026-05-11
   zetup = "'zetup' has been removed because it is unmaintained"; # Added 2026-01-19
   zeversolarlocal = throw "'zeversolarlocal' has been removed because it is unmaintained"; # Added 2026-01-28
   zope_component = throw "'zope_component' has been renamed to/replaced by 'zope-component'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87bf5404cb22..6ebb0fa8f82e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21729,8 +21729,6 @@ self: super: with self; {
 
   zdaemon = callPackage ../development/python-modules/zdaemon { };
 
-  zebrafy = callPackage ../development/python-modules/zebrafy { };
-
   zeek = (toPythonModule (pkgs.zeek.broker.override { python3 = python; })).py;
 
   zeep = callPackage ../development/python-modules/zeep { };
