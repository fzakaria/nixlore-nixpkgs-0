From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] gz-common: init at 7.4.0
Date: Tue, 31 Mar 2026 08:55:37 +0000
Message-ID: <505237.patch.0d31df23a3d4@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/0d31df23a3d4c3a887946a49940673132ec7388b
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes patch replacing FreeImage with STB headers (upstream PR #725),
since FreeImage was removed from nixpkgs due to security issues.
---
 pkgs/by-name/gz/gz-common/package.nix | 104 ++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-common/package.nix

diff --git a/pkgs/by-name/gz/gz-common/package.nix b/pkgs/by-name/gz/gz-common/package.nix
new file mode 100644
index 000000000000..fd370ddff241
--- /dev/null
+++ b/pkgs/by-name/gz/gz-common/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gz-cmake,
+  gz-math,
+  gz-utils,
+  tinyxml-2,
+  spdlog,
+  libuuid,
+  assimp,
+  gdal,
+  ffmpeg,
+  zlib,
+  ctestCheckHook,
+  python3,
+  gtest,
+  nix-update-script,
+  testers,
+  writableTmpDirAsHomeHook,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-common${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-common";
+    version = "7.4.0";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-common";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-XxAAva64aZWPk12H9dXioW/PmM42w5PSD8MnvM2dl5s=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      gz-cmake
+      # direct DT_NEEDED of libgz-common-graphics.so (linked via assimp/gdal)
+      zlib
+    ];
+
+    propagatedBuildInputs = [
+      assimp
+      ffmpeg
+      gdal
+      gz-math
+      gz-utils
+      spdlog
+      tinyxml-2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libuuid
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3
+      writableTmpDirAsHomeHook
+    ];
+
+    checkInputs = [ gtest ];
+
+    disabledTests = [
+      # Timing-sensitive under Nix build load
+      "INTEGRATION_encoder_timing"
+      "UNIT_WorkerPool_TEST"
+      # Signal handling is unreliable in the Nix sandbox
+      "UNIT_SignalHandler_TEST"
+    ];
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
+      description = "Common libraries for the Gazebo projects (audio, graphics, geospatial, AV)";
+      homepage = "https://github.com/gazebosim/gz-common";
+      changelog = "https://github.com/gazebosim/gz-common/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-common" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
