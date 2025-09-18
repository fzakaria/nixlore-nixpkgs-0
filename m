From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.catkin-pkg: remove package
Date: Thu, 18 Sep 2025 10:31:08 +0000
Message-ID: <443998.patch.ef5b27d9a9c0@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/ef5b27d9a9c01927f6604a6aacd412d2d99a1903
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catkin-pkg/default.nix     | 51 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/catkin-pkg/default.nix

diff --git a/pkgs/development/python-modules/catkin-pkg/default.nix b/pkgs/development/python-modules/catkin-pkg/default.nix
deleted file mode 100644
index c48d1b054b7b..000000000000
--- a/pkgs/development/python-modules/catkin-pkg/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  docutils,
-  pyparsing,
-  python-dateutil,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "catkin-pkg";
-  version = "1.0.0";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ros-infrastructure";
-    repo = "catkin_pkg";
-    rev = version;
-    hash = "sha256-lHUKhE9dQLO1MbkstUEiGrHc9Rm+bY/AmgLyh7AbvFQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    docutils
-    pyparsing
-    python-dateutil
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "catkin_pkg" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTestPaths = [ "test/test_flake8.py" ];
-
-  meta = {
-    changelog = "https://github.com/ros-infrastructure/catkin_pkg/blob/${version}/CHANGELOG.rst";
-    description = "Library for retrieving information about catkin packages";
-    homepage = "http://wiki.ros.org/catkin_pkg";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08fdfa2867b..8f2b42b983a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2388,8 +2388,6 @@ self: super: with self; {
     };
   };
 
-  catkin-pkg = callPackage ../development/python-modules/catkin-pkg { };
-
   catppuccin = callPackage ../development/python-modules/catppuccin { };
 
   cattrs = callPackage ../development/python-modules/cattrs { };
