From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quaternion: alias to numpy-quaternion
Date: Tue, 01 Sep 2026 06:25:23 +0000
Message-ID: <558696.patch.6130192a64ab@nixpkgs.nixlore.dev>
In-Reply-To: <558696@nixpkgs.nixlore.dev>
References: <558696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558696/commits/6130192a64ab410bd7de0546ab51d062cbf5a747
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently failing because of a metadata check failure.

The metadata check reveals that its pname should be "numpy-quaternion",
which is now taken by a new package expression for this same package in
https://github.com/NixOS/nixpkgs/pull/524057

As that package is a duplicate but its metadata is more correct,
let's drop the older "quaternion" package and alias it to the new one.
---
 .../python-modules/quaternion/default.nix     | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/quaternion/default.nix

diff --git a/pkgs/development/python-modules/quaternion/default.nix b/pkgs/development/python-modules/quaternion/default.nix
deleted file mode 100644
index bcd0b0698239..000000000000
--- a/pkgs/development/python-modules/quaternion/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-  numpy,
-  setuptools,
-
-  # dependencies
-  scipy,
-
-  # tests
-  pytest-cov-stub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "quaternion";
-  version = "2024.0.13";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "moble";
-    repo = "quaternion";
-    tag = "v${version}";
-    hash = "sha256-W35R+S6yzcKTpKtemjiLzH9v5owduUtos9DyoY28qbc=";
-  };
-
-  build-system = [
-    hatchling
-    numpy
-    setuptools
-  ];
-
-  dependencies = [
-    numpy
-    scipy
-  ];
-
-  pythonImportsCheck = [ "quaternion" ];
-
-  nativeCheckInputs = [
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Package add built-in support for quaternions to numpy";
-    homepage = "https://github.com/moble/quaternion";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ocfox ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index eabba51a9764..2779c801ec9d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -641,6 +641,7 @@ mapAliases {
   qscintilla-qt5 = warnAlias "'qscintilla-qt5' has been renamed to 'qscintilla'" qscintilla; # added 2026-07-24
   qscintilla-qt6 = warnAlias "'qscintilla-qt6' has been renamed to 'pyqt6-qscintilla'" pyqt6-qscintilla; # added 2026-07-24
   Quandl = throw "'Quandl' has been renamed to/replaced by 'quandl'"; # Converted to throw 2025-10-29
+  quaternion = numpy-quaternion; # Added 2026-08-31
   querystring_parser = throw "'querystring_parser' has been renamed to/replaced by 'querystring-parser'"; # Converted to throw 2025-10-29
   radian = throw "radian has been promoted to a top-level attribute name: `pkgs.radian`"; # added 2025-05-02
   radicale_infcloud = throw "'radicale_infcloud' has been renamed to/replaced by 'radicale-infcloud'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 451eb04d30b6..b3e5018199dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17659,8 +17659,6 @@ self: super: with self; {
 
   quart-trio = callPackage ../development/python-modules/quart-trio { };
 
-  quaternion = callPackage ../development/python-modules/quaternion { };
-
   qudida = callPackage ../development/python-modules/qudida { };
 
   querystring-parser = callPackage ../development/python-modules/querystring-parser { };
