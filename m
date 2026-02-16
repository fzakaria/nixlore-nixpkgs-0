From: "DuskyElf" <91879372+DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:34:40 +0000
Message-ID: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
In-Reply-To: <491124@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124/commits/e5a7a5bb422476ac559c207a8891b71d4d50a7b1
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 178 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |   3 +
 2 files changed, 181 insertions(+)
 create mode 100644 pkgs/by-name/vo/voxtype/package.nix

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
new file mode 100644
index 000000000000..696c846a8401
--- /dev/null
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -0,0 +1,178 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+
+  clang,
+  cmake,
+  gitMinimal,
+  installShellFiles,
+  libclang,
+  makeBinaryWrapper,
+  pkg-config,
+
+  alsa-lib,
+  dotool,
+  libnotify,
+  openssl,
+  pciutils,
+  wl-clipboard,
+  wtype,
+  xclip,
+  xdotool,
+
+  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+
+  vulkanSupport ? false,
+  shaderc,
+  vulkan-headers,
+  vulkan-loader,
+
+  onnxSupport ? false,
+  onnxruntime,
+
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+  waylandRuntimePackages ? [
+    dotool
+    wl-clipboard
+    wtype
+  ],
+
+  x11Support ? stdenv.hostPlatform.isLinux,
+  x11RuntimePackages ? [
+    xclip
+    xdotool
+  ],
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "voxtype";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "peteonrails";
+    repo = "voxtype";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2YYHwiTJVD8kDccMvZe0wsKfWw+C2B0qSDAqT3ze8Mg=";
+  };
+
+  cargoHash = "sha256-l0GibrwJfDfJmoPFggeTJbDyW2Bg3XLzG7eX3BbHVUs=";
+
+  buildFeatures =
+    [ ]
+    ++ lib.optionals vulkanSupport [ "gpu-vulkan" ]
+    ++ lib.optionals onnxSupport [
+      "parakeet-load-dynamic"
+      "moonshine"
+      "sensevoice"
+      "paraformer"
+      "dolphin"
+      "omnilingual"
+    ];
+
+  nativeBuildInputs = [
+    cmake
+    clang
+    gitMinimal # Required by whisper.cpp cmake
+    installShellFiles
+    makeBinaryWrapper
+    pkg-config
+  ]
+  ++ lib.optional vulkanSupport [
+    shaderc
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  buildInputs = [
+    alsa-lib
+    openssl
+  ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
+  ]
+  ++ lib.optionals onnxSupport [
+    onnxruntime
+  ];
+
+  env = {
+    # NOTE: set LIBCLANG_PATH so bindgen can locate libclang
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+
+    # NOTE: Ensure reproducible builds targeting AVX2-capable CPUs (x86-64-v3)
+    # This matches the portable AVX2 binaries we ship for other distros
+    RUSTFLAGS = lib.optionalString (
+      stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64
+    ) "-C target-cpu=x86-64-v3";
+  };
+
+  preBuild = ''
+    # NOTE: whisper.cpp cmake needs some help in sandbox
+    export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
+  ''
+  + lib.optionalString vulkanSupport ''
+    export VULKAN_SDK="${shaderc.bin}"
+  ''
+  + lib.optionalString onnxSupport ''
+    export ORT_LIB_LOCATION="${lib.getLib onnxruntime}/lib"
+  '';
+
+  postInstall = ''
+    install -Dm644 config/default.toml \
+      $out/share/voxtype/default-config.toml
+
+    wrapProgram $out/bin/voxtype \
+      --prefix PATH : ${
+        (lib.makeBinPath (
+          [
+            libnotify
+          ]
+          ++ lib.optionals vulkanSupport [
+            pciutils
+          ]
+          ++ lib.optionals waylandSupport waylandRuntimePackages
+          ++ lib.optionals x11Support x11RuntimePackages
+        ))
+        + lib.optionalString onnxSupport " \\"
+      }
+      ${lib.optionalString onnxSupport ''
+        --set ORT_DYLIB_PATH "${lib.getLib onnxruntime}/lib/libonnxruntime.so" \
+        --prefix LD_LIBRARY_PATH : "${lib.getLib onnxruntime}/lib"
+      ''}
+  ''
+  + lib.optionalString installManPages ''
+    installManPage target/debug/build/voxtype-*/out/man/*
+  ''
+  + lib.optionalString installShellCompletions ''
+    installShellCompletion packaging/completions/voxtype.{bash,zsh,fish}
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "Voice-to-text with push-to-talk for Wayland compositors";
+    longDescription = ''
+      Voxtype is a push-to-talk voice-to-text daemon for Linux.
+      Hold a hotkey while speaking, release to transcribe and output
+      text at your cursor position. Supports Whisper, Parakeet,
+      SenseVoice, Moonshine, Paraformer, Dolphin, and Omnilingual engines.
+    '';
+    homepage = "https://voxtype.io";
+    downloadPage = "https://voxtype.io/download/";
+    changelog = "https://github.com/peteonrails/voxtype/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ DuskyElf ];
+    platforms = lib.platforms.linux;
+    mainProgram = "voxtype";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca889888c1c5..9551a0828d86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3579,6 +3579,9 @@ with pkgs;
     vkbasalt32 = pkgsi686Linux.vkbasalt;
   };
 
+  voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
+  voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
+
   vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
 
   vpWithSixel = vp.override {
