From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] sdformat: init at 16.1.0
Date: Tue, 31 Mar 2026 08:55:34 +0000
Message-ID: <505237.patch.c4f9378dac77@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/c4f9378dac77b5b926de91bca23d9f230e16d884
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simulation Description Format parser used by Gazebo to load
robot and world models from .sdf files.
---
 pkgs/by-name/sd/sdformat/package.nix          | 82 +++++++++++++++++++
 .../python-modules/sdformat/default.nix       | 38 +++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdformat/package.nix
 create mode 100644 pkgs/development/python-modules/sdformat/default.nix

diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
new file mode 100644
index 000000000000..37715f1744c9
--- /dev/null
+++ b/pkgs/by-name/sd/sdformat/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  gz-math,
+  gz-utils,
+  tinyxml-2,
+  python3Packages,
+  ruby,
+  ctestCheckHook,
+  gtest,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "sdformat${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "sdformat";
+    version = "16.1.0";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "sdformat";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-iZ1it91NCJ8xUohp4WyoDfSEYGfp4MWT2DrtYCwjgjs=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      python3Packages.python
+      python3Packages.pybind11
+    ];
+
+    buildInputs = [
+      gz-cmake
+    ];
+
+    propagatedBuildInputs = [
+      gz-math
+      gz-utils
+      tinyxml-2
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3Packages.python
+      python3Packages.gz-math
+      ruby
+    ];
+
+    checkInputs = [ gtest ];
+
+    doCheck = true;
+
+    passthru = {
+      tests.pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      updateScript = nix-update-script {
+        extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
+      };
+    };
+
+    meta = {
+      description = "Simulation Description Format (SDF) parser and description files";
+      homepage = "https://sdformat.org/";
+      changelog = "https://github.com/gazebosim/sdformat/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "sdformat" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/sdformat/default.nix b/pkgs/development/python-modules/sdformat/default.nix
new file mode 100644
index 000000000000..58c7fce904f4
--- /dev/null
+++ b/pkgs/development/python-modules/sdformat/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  python,
+  pkgs,
+  gz-math,
+}:
+
+let
+  sdformat = pkgs.sdformat.override { python3Packages = python.pkgs; };
+in
+buildPythonPackage {
+  pname = "sdformat";
+  inherit (sdformat) version;
+  pyproject = false;
+
+  # The bindings are built by the C++ package; this just places them in
+  # site-packages for the selected interpreter.
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/${python.sitePackages}"
+    cp -r ${sdformat}/lib/python/. "$out/${python.sitePackages}/"
+    runHook postInstall
+  '';
+
+  dependencies = [
+    gz-math
+  ];
+
+  pythonImportsCheck = [
+    "sdformat"
+  ];
+
+  meta = sdformat.meta // {
+    description = "Python bindings for sdformat";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3692876325cf..0cf40d34e2c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18701,6 +18701,8 @@ self: super: with self; {
 
   sdflit = callPackage ../development/python-modules/sdflit { };
 
+  sdformat = callPackage ../development/python-modules/sdformat { };
+
   sdjson = callPackage ../development/python-modules/sdjson { };
 
   sdkmanager = callPackage ../development/python-modules/sdkmanager { };
