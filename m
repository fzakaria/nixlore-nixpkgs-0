From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] gz-transport: init at 15.1.0
Date: Tue, 31 Mar 2026 08:55:39 +0000
Message-ID: <505237.patch.1d7cc45e9db4@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/1d7cc45e9db4e30f7d9fb6573a5768381a1a34ee
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-transport/package.nix      | 149 ++++++++++++++++++
 .../python-modules/gz-transport/default.nix   |  38 +++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 189 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-transport/package.nix
 create mode 100644 pkgs/development/python-modules/gz-transport/default.nix

diff --git a/pkgs/by-name/gz/gz-transport/package.nix b/pkgs/by-name/gz/gz-transport/package.nix
new file mode 100644
index 000000000000..83e5bc6e61c0
--- /dev/null
+++ b/pkgs/by-name/gz/gz-transport/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gz-cmake,
+  gz-msgs,
+  gz-utils,
+  protobuf,
+  zeromq,
+  cppzmq,
+  sqlite,
+  libsodium,
+  libuuid,
+  python3Packages,
+  ctestCheckHook,
+  gtest,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-transport${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-transport";
+    version = "15.1.0";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-transport";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-a+PbuwTZ9zFRAJmnrbqmEpbecoetPat6LiAITP4sV2E=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      protobuf
+      python3Packages.python
+      python3Packages.pybind11
+    ];
+
+    buildInputs = [
+      gz-cmake
+      # direct DT_NEEDED of libgz-transport.so (linked via zeromq)
+      libsodium
+    ];
+
+    propagatedBuildInputs = [
+      gz-msgs
+      gz-utils
+      protobuf
+      zeromq
+      cppzmq
+      sqlite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libuuid
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3Packages.python
+      python3Packages.gz-msgs
+      python3Packages.protobuf
+    ];
+
+    postPatch = ''
+      # The gz_TEST.cc bash-completion tests hardcode /usr/bin/bash which
+      # doesn't exist in the Nix sandbox.
+      substituteInPlace src/cmd/gz_TEST.cc \
+        --replace-fail '/usr/bin/bash' '${stdenv.shell}'
+    '';
+
+    checkInputs = [ gtest ];
+
+    disabledTests = [
+      # Timing-sensitive under Nix build load
+      "INTEGRATION_twoProcsSrvCallSync1"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      # Timing-sensitive under Nix build load
+      "INTEGRATION_twoProcsPubSub"
+      "INTEGRATION_playback"
+      "INTEGRATION_recorder"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      # Timing-sensitive under Nix build load
+      "INTEGRATION_twoProcsPubSubStats"
+      "INTEGRATION_twoProcsSrvCallStress"
+      "INTEGRATION_twoProcsSrvCallSync1"
+      "INTEGRATION_twoProcsSrvCallWithoutInput"
+      "INTEGRATION_twoProcsSrvCallWithoutInputSync1"
+      "INTEGRATION_twoProcsSrvCallWithoutInputStress"
+      "INTEGRATION_twoProcsSrvCallWithoutOutput"
+      "UNIT_Node_TEST"
+      "UNIT_gz_TEST"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+      # These multi-process tests hang until the 240s ctest timeout, while
+      # their Stress/Sync1 variants pass in seconds.
+      "INTEGRATION_authPubSub"
+      "INTEGRATION_playback"
+      "INTEGRATION_recorder"
+      "INTEGRATION_twoProcsPubSub"
+      "INTEGRATION_twoProcsPubSubStats"
+      "INTEGRATION_twoProcsSrvCall"
+      "INTEGRATION_twoProcsSrvCallWithoutInput"
+      "INTEGRATION_twoProcsSrvCallWithoutOutput"
+    ];
+
+    preCheck = ''
+      # Python tests import gz.transport from the pybind11 module in the build
+      # tree; give it the same package layout the installed bindings have.
+      local pydir=$(mktemp -d)
+      mkdir -p $pydir/gz/transport
+      cp lib/_transport* $pydir/gz/transport/
+      cp ../python/src/__init__.py $pydir/gz/transport/
+      export PYTHONPATH=$pydir''${PYTHONPATH:+:$PYTHONPATH}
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
+      description = "Communication library for robot simulation using publish/subscribe and services";
+      homepage = "https://github.com/gazebosim/gz-transport";
+      changelog = "https://github.com/gazebosim/gz-transport/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-transport" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/gz-transport/default.nix b/pkgs/development/python-modules/gz-transport/default.nix
new file mode 100644
index 000000000000..5f676ef987e6
--- /dev/null
+++ b/pkgs/development/python-modules/gz-transport/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  python,
+  pkgs,
+  gz-msgs,
+}:
+
+let
+  gz-transport = pkgs.gz-transport.override { python3Packages = python.pkgs; };
+in
+buildPythonPackage {
+  pname = "gz-transport";
+  inherit (gz-transport) version;
+  pyproject = false;
+
+  # The bindings are built by the C++ package; this just places them in
+  # site-packages for the selected interpreter.
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/${python.sitePackages}"
+    cp -r ${gz-transport}/lib/python/. "$out/${python.sitePackages}/"
+    runHook postInstall
+  '';
+
+  dependencies = [
+    gz-msgs
+  ];
+
+  pythonImportsCheck = [
+    "gz.transport"
+  ];
+
+  meta = gz-transport.meta // {
+    description = "Python bindings for gz-transport";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ac30211e946..5b8eb37205cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7438,6 +7438,8 @@ self: super: with self; {
 
   gz-msgs = callPackage ../development/python-modules/gz-msgs { };
 
+  gz-transport = callPackage ../development/python-modules/gz-transport { };
+
   h11 = callPackage ../development/python-modules/h11 { };
 
   h2 = callPackage ../development/python-modules/h2 { };
