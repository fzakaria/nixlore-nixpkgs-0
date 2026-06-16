From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CloudReverb: init to v0.5
Date: Tue, 16 Jun 2026 18:53:09 +0000
Message-ID: <532413.patch.d8163ac706eb@nixpkgs.nixlore.dev>
In-Reply-To: <532413@nixpkgs.nixlore.dev>
References: <532413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532413/commits/d8163ac706ebdd1592ef2b6150ab911a568ca350
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud_reverb/package.nix | 88 ++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloud_reverb/package.nix

diff --git a/pkgs/by-name/cl/cloud_reverb/package.nix b/pkgs/by-name/cl/cloud_reverb/package.nix
new file mode 100644
index 000000000000..e5ab7a8ed359
--- /dev/null
+++ b/pkgs/by-name/cl/cloud_reverb/package.nix
@@ -0,0 +1,88 @@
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cloudreverb";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "xunil-cloud";
+    repo = "CloudReverb";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-erpJlS9VYvYyqYyKjyDuob7Jup+zLuj93j+BRAjPtl4=";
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
+  # JUCE dlopen's these at runtime, crashes without them
+  env.NIX_LDFLAGS = toString [
+    "-lX11"
+    "-lXext"
+    "-lXcursor"
+    "-lXinerama"
+    "-lXrandr"
+  ];
+
+  # Disable LTO to avoid optimization mismatch issues
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-fno-lto"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r CloudReverb_artefacts/Release/LV2 $out/lib/lv2
+    cp -r CloudReverb_artefacts/Release/VST3 $out/lib/vst3
+    install -Dm755 "CloudReverb_artefacts/Release/Standalone/CloudReverb" $out/bin/cloud_reverb
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Algorithmic reverb plugin based on CloudSeed";
+    homepage = "https://github.com/xunil-cloud/CloudReverb";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ crop ];
+    platforms = lib.platforms.linux;
+    mainProgram = "cloud_reverb";
+  };
+})
