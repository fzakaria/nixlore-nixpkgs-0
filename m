From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] gz-sensors: init at 10.1.1
Date: Tue, 31 Mar 2026 08:55:43 +0000
Message-ID: <505237.patch.4922ebb5a96c@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/4922ebb5a96c40aa0a54df717c14a2d62271efe9
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-sensors/package.nix | 108 +++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-sensors/package.nix

diff --git a/pkgs/by-name/gz/gz-sensors/package.nix b/pkgs/by-name/gz/gz-sensors/package.nix
new file mode 100644
index 000000000000..818ffa6b9e93
--- /dev/null
+++ b/pkgs/by-name/gz/gz-sensors/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gz-cmake,
+  gz-common,
+  gz-math,
+  gz-msgs,
+  gz-rendering,
+  gz-transport,
+  sdformat,
+  gz-utils,
+  eigen,
+  protobuf,
+  mesa,
+  ctestCheckHook,
+  python3,
+  gtest,
+  testers,
+  nix-update-script,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-sensors${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-sensors";
+    version = "10.1.1";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-sensors";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-rSfTxdEpeFkhg3NMvGgc9PrMal3qkUuLW7R/FCLOd/w=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      protobuf
+    ];
+
+    buildInputs = [
+      gz-cmake
+    ];
+
+    propagatedBuildInputs = [
+      gz-common
+      gz-math
+      gz-msgs
+      gz-rendering
+      gz-transport
+      sdformat
+      gz-utils
+      eigen
+      protobuf
+    ];
+
+    cmakeFlags = [
+      # Rendering tests run on Mesa's llvmpipe through ogre-next's headless EGL
+      # backend (see preCheck), so no GPU or display server is needed.
+      (lib.cmakeBool "DRI_TESTS" stdenv.hostPlatform.isLinux)
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3
+    ];
+
+    checkInputs = [ gtest ] ++ lib.optionals stdenv.hostPlatform.isLinux [ mesa ];
+
+    # The rendering tests share gz-transport topic names (e.g. /camera3/camera_info
+    # in both camera and depth_camera) within one partition, so running them in
+    # parallel makes them read each other's messages.
+    enableParallelChecking = !stdenv.hostPlatform.isLinux;
+
+    preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
+      export __EGL_VENDOR_LIBRARY_FILENAMES=${mesa}/share/glvnd/egl_vendor.d/50_mesa.json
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
+      description = "Sensor models for robot simulation with Gazebo";
+      homepage = "https://github.com/gazebosim/gz-sensors";
+      changelog = "https://github.com/gazebosim/gz-sensors/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-sensors" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
