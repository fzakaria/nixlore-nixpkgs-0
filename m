From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.pyeiscp: drop
Date: Fri, 06 Feb 2026 16:12:47 +0000
Message-ID: <487673.patch.0ab1b009af9f@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/0ab1b009af9f36c055db631706a2a21a319b4ea6
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was previously a home-assistant dependency, but dropped mid 2025.
---
 .../python-modules/pyeiscp/default.nix        | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyeiscp/default.nix

diff --git a/pkgs/development/python-modules/pyeiscp/default.nix b/pkgs/development/python-modules/pyeiscp/default.nix
deleted file mode 100644
index c951f0b9ff86..000000000000
--- a/pkgs/development/python-modules/pyeiscp/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netifaces,
-}:
-
-buildPythonPackage {
-  pname = "pyeiscp";
-  version = "0.0.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "winterscar";
-    repo = "python-eiscp";
-    rev = "5f9ab5428ffa27a813dbfb00d392a0f76055137a"; # this is 0.0.7; tags are weird and from the original project this was forked from
-    hash = "sha256-jmOPX0PnrKOs9kQZxlEpvp6Ck0kYXfWE6TgtKsOAHfs=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    netifaces
-  ];
-
-  doCheck = false; # no useful tests
-
-  pythonImportsCheck = [
-    "pyeiscp"
-  ];
-
-  meta = {
-    description = "Python asyncio module to interface with Anthem AVM and MRX receivers";
-    homepage = "https://github.com/winterscar/python-eiscp";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2fe396a51c42..b886a77fd4ca 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -343,6 +343,7 @@ mapAliases {
   pycrc = throw "'pycrc' has been removed because its source is unavailable"; # Added 2025-12-22
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
   pyechonest = throw "pyechonest was removed because it was broken and unmaintained"; # added 2025-08-26
+  pyeiscp = throw "'pyeiscp' was removed because it was an unmaintained leaf package."; # added 2026-01-22
   pyezviz = throw "pyeziz has been removed in favor of pyevizapi, where development continues"; # added 2025-06-11
   pyfantom = throw "pyfantom has been removed because it does not work with python3 and has not been updated for 12 years"; # added 2025-03-25
   pyflick = throw "pyflick was removed because Flick Electric no longer exists"; # added 2025-12-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6e52a30c78e..e483cd45b820 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13440,8 +13440,6 @@ self: super: with self; {
 
   pyeight = callPackage ../development/python-modules/pyeight { };
 
-  pyeiscp = callPackage ../development/python-modules/pyeiscp { };
-
   pyelectra = callPackage ../development/python-modules/pyelectra { };
 
   pyelftools = callPackage ../development/python-modules/pyelftools { };
