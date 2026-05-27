From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esig: drop
Date: Wed, 27 May 2026 19:46:02 +0000
Message-ID: <524982.patch.a3929bb4bc45@nixpkgs.nixlore.dev>
In-Reply-To: <524982@nixpkgs.nixlore.dev>
References: <524982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524982/commits/a3929bb4bc45a163b5e50a3ee7ec211d1daed705
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esig has been broken since February 2025 [1] and has seen its last
upstream change in December 2024 [2].

[1] https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python313Packages.esig.x86_64-linux
[2] https://github.com/datasig-ac-uk/esig
---
 .../python-modules/esig/default.nix           | 55 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/esig/default.nix

diff --git a/pkgs/development/python-modules/esig/default.nix b/pkgs/development/python-modules/esig/default.nix
deleted file mode 100644
index db45eed834c1..000000000000
--- a/pkgs/development/python-modules/esig/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  cmake,
-  ninja,
-  oldest-supported-numpy,
-  scikit-build,
-  setuptools,
-  numpy,
-  iisignature,
-  boost,
-}:
-
-buildPythonPackage rec {
-  pname = "esig";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-s0500Kc3i+sd9hZIBXMFfu9KtM0iexqJpEZVmrw0Obw=";
-  };
-
-  buildInputs = [ boost ];
-
-  dontUseCmakeConfigure = true;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    oldest-supported-numpy
-    scikit-build
-    setuptools
-  ];
-
-  propagatedBuildInputs = [ numpy ];
-
-  optional-dependencies = {
-    iisignature = [ iisignature ];
-  };
-
-  # PyPI tarball has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "esig" ];
-
-  meta = {
-    description = "This package provides \"rough path\" tools for analysing vector time series";
-    homepage = "https://github.com/datasig-ac-uk/esig";
-    changelog = "https://github.com/datasig-ac-uk/esig/blob/release/CHANGELOG";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9a32045bd131..f000accfe1f3 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -198,6 +198,7 @@ mapAliases {
   emailthreads = throw "'emailthreads' has been removed because the upstream repository was archived in 2024"; # Added 2026-04-09
   enocean = throw "'enocean' was removed because Home Assistant switched to 'enocean-async'"; # added 2026-03-31
   eris = throw "eris has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
+  esig = throw "'esig' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-27
   et_xmlfile = throw "'et_xmlfile' has been renamed to/replaced by 'et-xmlfile'"; # Converted to throw 2025-10-29
   ev3dev2 = throw "'ev3dev2' has been renamed to/replaced by 'python-ev3dev2'"; # Converted to throw 2025-10-29
   eyeD3 = throw "'eyeD3' has been renamed to/replaced by 'eyed3'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a18a31464372..2c1ee538718f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5146,8 +5146,6 @@ self: super: with self; {
 
   eseries = callPackage ../development/python-modules/eseries { };
 
-  esig = callPackage ../development/python-modules/esig { };
-
   esp-idf-size = callPackage ../development/python-modules/esp-idf-size { };
 
   espeak-phonemizer = callPackage ../development/python-modules/espeak-phonemizer { };
