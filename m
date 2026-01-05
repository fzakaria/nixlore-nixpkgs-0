From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdelay: init at 1.0.4
Date: Mon, 05 Jan 2026 12:56:09 +0000
Message-ID: <477142.patch.6868ec29ec62@nixpkgs.nixlore.dev>
In-Reply-To: <477142@nixpkgs.nixlore.dev>
References: <477142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477142/commits/6868ec29ec628b91eabea3a20db5b2dc0264181c
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdelay/package.nix | 110 +++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/qd/qdelay/package.nix

diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
new file mode 100644
index 000000000000..50ff33fa3933
--- /dev/null
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  fontconfig,
+  freetype,
+  libX11,
+  libXcomposite,
+  libXcursor,
+  libXdmcp,
+  libXext,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qdelay";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "tiagolr";
+    repo = "qdelay";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-6V9L8GTAHN3bzVZ00XlSwh71ZQrx4o37J8kOZtRzjC8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    writableTmpDirAsHomeHook # fontconfig cache
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    alsa-lib
+    libX11
+    libXcomposite
+    libXcursor
+    libXdmcp
+    libXext
+    libXinerama
+    libXrandr
+    libXtst
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DCOPY_PLUGIN_AFTER_BUILD=FALSE"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'juce::juce_recommended_lto_flags' '# Not forcing LTO'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/vst3
+
+  ''
+  + (
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        cp -R QDelay_artefacts/Release/Standalone/QDelay.app \
+          $out/Applications/QDelay.app
+        ln -s \
+          $out/Applications/QDelay.app/Contents/MacOS/QDelay \
+          $out/bin/QDelay
+      ''
+    else
+      ''
+        install -Dm755 \
+          QDelay_artefacts/Release/Standalone/QDelay \
+          $out/bin/QDelay
+
+        mkdir -p $out/bin $out/lib/lv2
+        cp -r "QDelay_artefacts/Release/LV2/QDelay.lv2" $out/lib/lv2
+      ''
+  )
+  + ''
+    cp -r "QDelay_artefacts/Release/VST3/QDelay.vst3" $out/lib/vst3
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Dual delay with more features than it should";
+    homepage = "https://github.com/tiagolr/qdelay";
+    changelog = "https://github.com/tiagolr/qdelay/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    mainProgram = "QDelay";
+    platforms = lib.platforms.all;
+  };
+})
