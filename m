From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] gz-msgs: init at 12.0.2
Date: Tue, 31 Mar 2026 08:55:38 +0000
Message-ID: <505237.patch.1519da394179@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/1519da394179bfefbce84c5b2c62af2ecb12c895
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-msgs/package.nix           | 92 +++++++++++++++++++
 .../python-modules/gz-msgs/default.nix        | 38 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-msgs/package.nix
 create mode 100644 pkgs/development/python-modules/gz-msgs/default.nix

diff --git a/pkgs/by-name/gz/gz-msgs/package.nix b/pkgs/by-name/gz/gz-msgs/package.nix
new file mode 100644
index 000000000000..092860c02b8e
--- /dev/null
+++ b/pkgs/by-name/gz/gz-msgs/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  gz-math,
+  gz-tools,
+  gz-utils,
+  protobuf,
+  tinyxml-2,
+  python3Packages,
+  ctestCheckHook,
+  gtest,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-msgs${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-msgs";
+    version = "12.0.2";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-msgs";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-yKuD08jZtQmtCWO/TvLngqhRVAbu4bZC9B4e9KxKr4M=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      python3Packages.python
+    ];
+
+    propagatedNativeBuildInputs = [
+      protobuf
+    ];
+
+    buildInputs = [
+      gz-cmake
+    ];
+
+    propagatedBuildInputs = [
+      gz-math
+      gz-tools
+      gz-utils
+      protobuf
+      tinyxml-2
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3Packages.python
+      python3Packages.protobuf
+    ];
+
+    checkInputs = [ gtest ];
+
+    preCheck = ''
+      # Python tests import the protobuf bindings generated in the build tree.
+      export PYTHONPATH=$PWD/gz_msgs_gen/python''${PYTHONPATH:+:$PYTHONPATH}
+    '';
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
+      description = "Protobuf messages for the Gazebo robot simulation libraries";
+      homepage = "https://github.com/gazebosim/gz-msgs";
+      changelog = "https://github.com/gazebosim/gz-msgs/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-msgs" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/gz-msgs/default.nix b/pkgs/development/python-modules/gz-msgs/default.nix
new file mode 100644
index 000000000000..df17a479574d
--- /dev/null
+++ b/pkgs/development/python-modules/gz-msgs/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  python,
+  pkgs,
+  protobuf,
+}:
+
+let
+  gz-msgs = pkgs.gz-msgs.override { python3Packages = python.pkgs; };
+in
+buildPythonPackage {
+  pname = "gz-msgs";
+  inherit (gz-msgs) version;
+  pyproject = false;
+
+  # The bindings are built by the C++ package; this just places them in
+  # site-packages for the selected interpreter.
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/${python.sitePackages}"
+    cp -r ${gz-msgs}/lib/python/. "$out/${python.sitePackages}/"
+    runHook postInstall
+  '';
+
+  dependencies = [
+    protobuf
+  ];
+
+  pythonImportsCheck = [
+    "gz.msgs.vector3d_pb2"
+  ];
+
+  meta = gz-msgs.meta // {
+    description = "Python bindings for gz-msgs";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0cf40d34e2c3..4ac30211e946 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7436,6 +7436,8 @@ self: super: with self; {
 
   gz-math = callPackage ../development/python-modules/gz-math { };
 
+  gz-msgs = callPackage ../development/python-modules/gz-msgs { };
+
   h11 = callPackage ../development/python-modules/h11 { };
 
   h2 = callPackage ../development/python-modules/h2 { };
