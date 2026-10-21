From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-vinput: init at 2.4.2
Date: Wed, 21 Oct 2026 12:18:23 +0000
Message-ID: <576811.patch.c1ea8ed22da6@nixpkgs.nixlore.dev>
In-Reply-To: <576811@nixpkgs.nixlore.dev>
References: <576811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811/commits/c1ea8ed22da60443ced33fafaee3dff9596e7dd1
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voice input addon for Fcitx5, with local (sherpa-onnx) and cloud ASR. Built from source.

- Local ASR can be turned off with enableLocalAsr = false, which builds the variant without onnxruntime and sherpa-onnx; pname and meta.description follow the variant.
- The lite build is exposed as the top-level fcitx5-vinput-lite attribute so Hydra builds and caches it.
- VINPUT_RUNTIME_MODE=system: the default bundled mode copies the sherpa-onnx and onnxruntime
  libraries that CMake located out of the store into $out/lib/fcitx5-vinput and points the
  daemon INSTALL_RPATH at that directory. Linking against the store copies keeps them shared
  and installs nothing.
- VINPUT_FETCH_CLI11 and VINPUT_FETCH_NLOHMANN_JSON are off: both come from nixpkgs, and
  letting upstream fetch them would need the network at build time.
- The command provider shells out to python3 and dlopens libopus; the Qt hook does not wrap
  those binaries, so they are wrapped in postFixup.

Assisted-by: CodeBuddy Code 2.171.0 (model auto/hy4-preview)
---
 pkgs/by-name/fc/fcitx5-vinput/package.nix | 115 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-vinput/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
new file mode 100644
index 000000000000..23cdddf48463
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-vinput/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gettext,
+  fcitx5,
+  makeBinaryWrapper,
+  qt6,
+  autoPatchelfHook,
+  systemdLibs,
+  curl,
+  libarchive,
+  openssl,
+  pipewire,
+  cli11,
+  nlohmann_json,
+  clang,
+  mold,
+  onnxruntime,
+  sherpa-onnx,
+  libopus,
+  python3,
+  nix-update-script,
+  enableLocalAsr ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fcitx5-vinput" + lib.optionalString (!enableLocalAsr) "-lite";
+  version = "2.4.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "fcitx5-vinput";
+    repo = "fcitx5-vinput";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jZxyxDEUYuGDh7c27yiGYn6BW0KzfgwX+HW9nXmvCoo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gettext
+    fcitx5
+    makeBinaryWrapper
+    qt6.wrapQtAppsHook
+    autoPatchelfHook
+    clang
+    mold
+  ];
+
+  buildInputs = [
+    fcitx5
+    systemdLibs
+    curl
+    libarchive
+    openssl
+    pipewire
+    qt6.qtbase
+    cli11
+    nlohmann_json
+  ]
+  ++ lib.optionals enableLocalAsr [
+    onnxruntime
+    sherpa-onnx
+  ];
+
+  cmakeFlags = [
+    # "bundled" copies the sherpa-onnx and onnxruntime libraries that find_library() located
+    # out of the store into $out/lib/fcitx5-vinput, and points the daemon's INSTALL_RPATH at
+    # that directory. "system" links against the store copies instead and installs nothing.
+    (lib.cmakeFeature "VINPUT_RUNTIME_MODE" "system")
+    (lib.cmakeBool "VINPUT_ENABLE_LOCAL_ASR" enableLocalAsr)
+    (lib.cmakeBool "VINPUT_FETCH_CLI11" false)
+    (lib.cmakeBool "VINPUT_FETCH_NLOHMANN_JSON" false)
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "clang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "clang++")
+    (lib.cmakeFeature "CMAKE_LINKER" "mold")
+    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-fuse-ld=mold")
+    (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS" "-fuse-ld=mold")
+  ];
+
+  # The command provider shells out to python3 and dlopens libopus. The Qt hook
+  # leaves these binaries alone (the Qt code lives in the plugin .so), so wrap
+  # them here, skipping anything it did wrap.
+  postFixup = ''
+    for program in $out/bin/*; do
+      if head -c 2 "$program" | grep -q '#!'; then
+        continue
+      fi
+      wrapProgram "$program" \
+        --prefix PATH : ${lib.makeBinPath [ python3 ]} \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libopus ]}
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description =
+      if enableLocalAsr then
+        "Voice input addon for Fcitx5 with local and cloud ASR"
+      else
+        "Voice input addon for Fcitx5 with only cloud ASR";
+    homepage = "https://github.com/fcitx5-vinput/fcitx5-vinput";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ myul ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vinput";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41949a23733e..99a506ee9566 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -976,6 +976,8 @@ with pkgs;
 
   dehinter = with python3Packages; toPythonApplication dehinter;
 
+  fcitx5-vinput-lite = fcitx5-vinput.override { enableLocalAsr = false; };
+
   gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
     enableExecutable = false;
     enableWsi = true;
