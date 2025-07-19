From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] treewide: cleanup after `pythonOlder` n. 2: leftover comments
Date: Sat, 19 Jul 2025 09:22:47 +0000
Message-ID: <426616.patch.34ba803ef29b@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/34ba803ef29b8606054fdf49d7da1fa7d53abc37
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one required two windows:
- in one, i ran `git diff staging` and searched for the comments with
  this regex: ^\s*# (god bless Less)
- in another, i opened an editor and removed those lines
---
 pkgs/by-name/pw/pwgen-secure/package.nix                      | 2 --
 .../python-modules/dataclasses-serialization/default.nix      | 2 --
 pkgs/development/python-modules/entrance/default.nix          | 2 --
 pkgs/development/python-modules/pure-protobuf/default.nix     | 1 -
 .../python-modules/sphinxcontrib-fulltoc/default.nix          | 3 ---
 pkgs/development/python-modules/svgwrite/default.nix          | 2 --
 pkgs/development/python-modules/zigpy-cc/default.nix          | 4 ----
 7 files changed, 16 deletions(-)

diff --git a/pkgs/by-name/pw/pwgen-secure/package.nix b/pkgs/by-name/pw/pwgen-secure/package.nix
index 02e18ca2593c..6ef3ee8f8570 100644
--- a/pkgs/by-name/pw/pwgen-secure/package.nix
+++ b/pkgs/by-name/pw/pwgen-secure/package.nix
@@ -13,8 +13,6 @@ buildPythonApplication rec {
   version = "0.9.1";
   pyproject = true;
 
-  # it needs `secrets` which was introduced in 3.6
-
   # GH is newer than Pypi and contains both library *and* the actual program
   # whereas Pypi only has the library
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/dataclasses-serialization/default.nix b/pkgs/development/python-modules/dataclasses-serialization/default.nix
index f9b05df532cd..ded41de2cda2 100644
--- a/pkgs/development/python-modules/dataclasses-serialization/default.nix
+++ b/pkgs/development/python-modules/dataclasses-serialization/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   pname = "dataclasses-serialization";
   version = "1.3.1";
 
-  # upstream requires >= 3.6 but only 3.7 includes dataclasses
-
   format = "setuptools";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index 11d45242b539..db446111911a 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -43,8 +43,6 @@ buildPythonPackage rec {
     hash = "sha256-PvsP6HXCllW102h3o7abz9uC2AZTwvg5qIqP+rdkk6Y=";
   };
 
-  # The versions of `sanic` and `websockets` in nixpkgs only support 3.6 or later
-
   # No useful tests
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
index e551411e3adf..815b74f822f8 100644
--- a/pkgs/development/python-modules/pure-protobuf/default.nix
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   version = "3.1.4";
 
   format = "pyproject";
-  # < 3.10 requires get-annotations which isn't packaged yet
 
   src = fetchFromGitHub {
     owner = "eigenein";
diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
index 7394f9dd8dd2..88104fd1a411 100644
--- a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
@@ -11,9 +11,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   format = "setuptools";
 
-  # pkgutil namespaces are broken in nixpkgs (because they can't scan multiple
-  # directories). But python2 is EOL, so not supporting it, should be ok.
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1nbwflv9szyh37yr075xhck8b4gg2c7g3sa38mfi7wv7qhpxcif8";
diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
index 953f20d1e042..39996bd1ec82 100644
--- a/pkgs/development/python-modules/svgwrite/default.nix
+++ b/pkgs/development/python-modules/svgwrite/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
     hash = "sha256-uOsrDhE9AwWU7GIrCVuL3uXTPqtrh8sofvo2C5t+25I=";
   };
 
-  # svgwrite requires Python 3.6 or newer
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
index 3b747b4b595a..7660479834bf 100644
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ b/pkgs/development/python-modules/zigpy-cc/default.nix
@@ -15,10 +15,6 @@ buildPythonPackage rec {
   version = "0.5.2";
   format = "setuptools";
 
-  # https://github.com/Martiusweb/asynctest/issues/152
-  # broken by upstream python bug with asynctest and
-  # is used exclusively by home-assistant with python 3.8
-
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-cc";
