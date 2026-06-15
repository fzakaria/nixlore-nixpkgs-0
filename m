From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kr106: init at version v2.5.13
Date: Mon, 15 Jun 2026 22:25:05 +0000
Message-ID: <532108.patch.8a8fb0c6e482@nixpkgs.nixlore.dev>
In-Reply-To: <532108@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108/commits/8a8fb0c6e48295c2e8d9cee4cc636c8923823c29
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basically the version proposed by @liberodark

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/kr/kr106/package.nix | 92 +++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/kr/kr106/package.nix

diff --git a/pkgs/by-name/kr/kr106/package.nix b/pkgs/by-name/kr/kr106/package.nix
new file mode 100644
index 000000000000..06a3167c1b05
--- /dev/null
+++ b/pkgs/by-name/kr/kr106/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  freetype,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kr106";
+  version = "2.5.13";
+
+  src = fetchFromGitHub {
+    owner = "kayrockscreenprinting";
+    repo = "ultramaster_kr106";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-R0nvtdhhrT+ucpBSsWjJEUCInd4/0jDammlUsaCgL6M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    freetype
+    fontconfig
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "KR106_COPY_AFTER_BUILD" false)
+  ];
+
+  # JUCE dlopen's these at runtime, crashes without them
+  env.NIX_LDFLAGS = toString [
+    "-lX11"
+    "-lXext"
+    "-lXcursor"
+    "-lXinerama"
+    "-lXrandr"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r KR106_artefacts/Release/LV2  $out/lib/lv2
+    cp -r KR106_artefacts/Release/VST3 $out/lib/vst3
+    cp -r KR106_artefacts/Release/CLAP $out/lib/clap
+    install -Dm755 "KR106_artefacts/Release/Standalone/Ultramaster KR-106" $out/bin/kr106
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Synthesizer plugin emulating the Roland Juno-6, Juno-60 and Juno-106";
+    homepage = "https://kayrock.org/kr106";
+    downloadPage = "https://github.com/kayrockscreenprinting/ultramaster_kr106";
+    changelog = "https://kayrock.org/kr106/changelog.html";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ crop ];
+    platforms = lib.platforms.linux;
+    mainProgram = "kr106";
+  };
+})
