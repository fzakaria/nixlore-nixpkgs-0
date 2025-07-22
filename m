From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feather-tk: init at 0.3.0
Date: Tue, 22 Jul 2025 10:41:58 +0000
Message-ID: <427417.patch.88b5a752cf45@nixpkgs.nixlore.dev>
In-Reply-To: <427417@nixpkgs.nixlore.dev>
References: <427417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427417/commits/88b5a752cf451e572e60b426ca3f26cde4ce189c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 98 ++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/fe/feather-tk/package.nix

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
new file mode 100644
index 000000000000..4a20a2e65246
--- /dev/null
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  freetype,
+  glfw,
+  gtk3,
+  libGL,
+  libpng,
+  lunasvg,
+  nlohmann_json,
+  plutovg,
+  xorg,
+  zlib,
+  nativeFileDialog ? null,
+  python3Packages ? null,
+  enableNFD ? false,
+  enablePython ? false,
+  enableTests ? false,
+  enableExamples ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "feather-tk";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "darbyjohnston";
+    repo = "feather-tk";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-776V1nMsAatGkYNBq7QFRX28cI3/NU/2YRSbhfezr0g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+
+  buildInputs =
+    [
+      freetype
+      glfw
+      lunasvg
+      plutovg
+      nlohmann_json
+      libpng
+      zlib
+      libGL
+    ]
+    ++ lib.optionals (enableNFD && nativeFileDialog != null) [
+      nativeFileDialog
+    ]
+    ++ lib.optionals (enableNFD && stdenv.isLinux) [
+      gtk3
+    ]
+    ++ lib.optionals enablePython [
+      python3Packages.pybind11
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeBool "feather_tk_UI_LIB" true)
+    (lib.cmakeFeature "feather_tk_API" "GL_4_1")
+    (lib.cmakeBool "feather_tk_nfd" enableNFD)
+    (lib.cmakeBool "feather_tk_PYTHON" enablePython)
+    (lib.cmakeBool "feather_tk_TESTS" enableTests)
+    (lib.cmakeBool "feather_tk_EXAMPLES" enableExamples)
+    (lib.cmakeFeature "feather_tk_BUILD" "default")
+  ];
+
+  doCheck = enableTests;
+
+  nativeCheckInputs = lib.optionals (enableTests && stdenv.isLinux) [
+    xorg.xvfb-run
+  ];
+
+  checkPhase = lib.optionalString enableTests ''
+    runHook preCheck
+
+    cd feather-tk/src/feather-tk-build
+    ${if stdenv.isLinux then "xvfb-run" else ""} ctest --verbose -C Release
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Lightweight toolkit for building cross-platform applications";
+    homepage = "https://github.com/darbyjohnston/feather-tk";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
