From: "Sid Bayeck" <sidbayeck@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speedynote: init at 1.6.3
Date: Mon, 28 Sep 2026 14:54:02 +0000
Message-ID: <567899.patch.ed49513edccb@nixpkgs.nixlore.dev>
In-Reply-To: <567899@nixpkgs.nixlore.dev>
References: <567899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567899/commits/ed49513edccb08c9cda302e1c529d13e8a91fe08
X-GitHub-Login: XaydBayeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speedynote/dont-install-onnxruntime.patch |  29 +++++
 pkgs/by-name/sp/speedynote/package.nix        | 119 ++++++++++++++++++
 2 files changed, 148 insertions(+)
 create mode 100644 pkgs/by-name/sp/speedynote/dont-install-onnxruntime.patch
 create mode 100644 pkgs/by-name/sp/speedynote/package.nix

diff --git a/pkgs/by-name/sp/speedynote/dont-install-onnxruntime.patch b/pkgs/by-name/sp/speedynote/dont-install-onnxruntime.patch
new file mode 100644
index 000000000000..8ce0ff208437
--- /dev/null
+++ b/pkgs/by-name/sp/speedynote/dont-install-onnxruntime.patch
@@ -0,0 +1,29 @@
+Do not install libonnxruntime.so* into $out/lib.
+
+SpeedyNote links ONNX Runtime as a private dependency. Upstream bundles the
+prebuilt .so next to the binary and resolves it via INSTALL_RPATH=$ORIGIN/../lib,
+which suits FHS layouts. In nixpkgs we link the nixpkgs-built onnxruntime and
+resolve it from the store via RPATH; installing a copy into the output only
+duplicates ~28 MB of store per closure and leaves $out/lib holding a library
+that nothing else consumes.
+
+CMake keeps the absolute path to an external library in the install RPATH
+(it is no longer "installed by this project"), so removing this rule is what
+makes the nix store path survive into the final binary.
+
+Upstream-status: not submitted (packaging-specific).
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index da38dc8..fb997c8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1355,9 +1355,5 @@ elseif(UNIX AND NOT ANDROID)
+         if(OCR_MODEL_FILES)
+             install(FILES ${OCR_MODEL_FILES} DESTINATION share/speedynote/ocr-models)
+         endif()
+-        file(GLOB ONNXRUNTIME_SO_FILES "${ONNXRUNTIME_ROOT}/lib/libonnxruntime.so*")
+-        if(ONNXRUNTIME_SO_FILES)
+-            install(FILES ${ONNXRUNTIME_SO_FILES} DESTINATION lib)
+-        endif()
+     endif()
+ endif()
diff --git a/pkgs/by-name/sp/speedynote/package.nix b/pkgs/by-name/sp/speedynote/package.nix
new file mode 100644
index 000000000000..d6ba51a4ed2b
--- /dev/null
+++ b/pkgs/by-name/sp/speedynote/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  pkg-config,
+  cmake,
+  qt6,
+  mupdf,
+  harfbuzz,
+  freetype,
+  libjpeg,
+  openjpeg,
+  gumbo,
+  mujs,
+  onnxruntime,
+  useModelScope ? true,
+  ...
+}:
+
+let
+  baseUrl =
+    if useModelScope then
+      "https://www.modelscope.cn/models/RapidAI/RapidOCR/resolve/v3.8.0/onnx/PP-OCRv5/rec"
+    else
+      "https://huggingface.co/RapidAI/RapidOCR/resolve/v3.8.0/onnx/PP-OCRv5/rec";
+  ocr_models = {
+    latin_rec = fetchurl {
+      url = "${baseUrl}/latin_PP-OCRv5_rec_mobile.onnx";
+      sha256 = "b20bd37c168a570f583afbc8cd7925603890efbcdc000a59e22c269d160b5f5a";
+    };
+    ch_rec = fetchurl {
+      url = "${baseUrl}/ch_PP-OCRv5_rec_mobile.onnx";
+      sha256 = "5825fc7ebf84ae7a412be049820b4d86d77620f204a041697b0494669b1742c5";
+    };
+    korean_rec = fetchurl {
+      url = "${baseUrl}/korean_PP-OCRv5_rec_mobile.onnx";
+      sha256 = "cd6e2ea50f6943ca7271eb8c56a877a5a90720b7047fe9c41a2e541a25773c9b";
+    };
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "speedynote";
+  version = "1.6.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "alpha-liu-01";
+    repo = "SpeedyNote";
+    tag = "v${version}";
+    sha256 = "sha256-2vaRmvkdu3sYIsMCwYxIfLdLpJykdwCZETraaTTEnic";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    mupdf
+    harfbuzz
+    freetype
+    libjpeg
+    openjpeg
+    gumbo
+    mujs
+  ];
+
+  patches = [
+    ./dont-install-onnxruntime.patch
+  ];
+
+  preConfigure =
+    let
+      onnx_place = "linux/onnxruntime-build";
+      model_place = "linux/ocr-models";
+    in
+    ''
+      mkdir -p ${onnx_place}
+      ln -s ${onnxruntime.dev}/include ${onnx_place}/include
+      ln -s ${onnxruntime}/lib ${onnx_place}/lib
+
+      mkdir -p ${model_place}
+      cp ${ocr_models.latin_rec} ${model_place}/latin_rec.onnx
+      cp ${ocr_models.ch_rec} ${model_place}/ch_rec.onnx
+      cp ${ocr_models.korean_rec} ${model_place}/korean_rec.onnx
+    '';
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    test -f "$out/share/speedynote/ocr-models/latin_rec.onnx"
+    test -f "$out/share/speedynote/ocr-models/ch_rec.onnx"
+    test -f "$out/share/speedynote/ocr-models/korean_rec.onnx"
+  '';
+
+  postFixup = ''
+    real=$out/bin/.speedynote-wrapped
+    [ -f "$real" ] || real=$out/bin/speedynote
+    patchelf --add-rpath "${onnxruntime}/lib" $real
+  '';
+
+  meta = with lib; {
+    description = "A simple note app with good performance and PDF import support";
+    homepage = "https://github.com/alpha-liu-01/SpeedyNote";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    mainProgram = "speedynote";
+    maintainers = with lib.maintainers; [ sidbayeck ];
+  };
+}
