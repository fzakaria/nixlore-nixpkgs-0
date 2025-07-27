From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quasar: init at 1.0.6
Date: Sun, 27 Jul 2025 05:54:09 +0000
Message-ID: <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
In-Reply-To: <428784@nixpkgs.nixlore.dev>
References: <428784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428784/commits/50a6b54f416e027b2203ab1d0c9a1777e7fee09f
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quasar/package.nix | 91 ++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/qu/quasar/package.nix

diff --git a/pkgs/by-name/qu/quasar/package.nix b/pkgs/by-name/qu/quasar/package.nix
new file mode 100644
index 000000000000..f05558805d68
--- /dev/null
+++ b/pkgs/by-name/qu/quasar/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  alsa-lib,
+  xorg,
+  libGL,
+  freetype,
+  ninja,
+  python3,
+  pkg-config,
+  jack1,
+}:
+
+stdenv.mkDerivation {
+  pname = "quasar";
+  version = "0-unstable-2024-12-23";
+
+  src = fetchFromGitHub {
+    owner = "DarkRTA";
+    repo = "quasar";
+    rev = "11e24bb569ef914e1a9641323a2b9edd5b0b3e95";
+    hash = "sha256-nNGaNFUIZp+rP6K6fbg+HnWpev5M44K47MGapTAyvPE=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    ninja
+    python3
+    pkg-config
+  ];
+
+  buildInputs = [
+    freetype
+    alsa-lib
+    libGL
+    xorg.libX11
+    xorg.libXinerama
+    xorg.libXext
+    xorg.libXcursor
+    jack1
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    for f in lv2 vst2 vst3 standalone; do
+      python build-scripts/configure.py $f
+      mv build.ninja $f.ninja
+    done
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    for f in lv2 vst2 vst3 standalone; do
+      ninja -f $f.ninja
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd out
+      install -Dm755 Quasar $out/bin/Quasar
+      install -Dm644 Quasar.vst2.so $out/lib/vst/Quasar.so
+
+      mkdir -p $out/lib/lv2
+      cp -r Quasar.lv2 $out/lib/lv2/Quasar.lv2
+
+      mkdir -p $out/lib/vst3
+      cp -r Quasar.vst3 $out/lib/vst3/Quasar.vst3
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Linux-focused fork of Matt Tytel's Vital, a spectral warping wavetable synthesizer";
+    homepage = "https://github.com/DarkRTA/quasar";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+    mainProgram = "Quasar";
+  };
+}
