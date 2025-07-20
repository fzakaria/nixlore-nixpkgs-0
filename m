From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tal-noisemaker: init at 5.0.6
Date: Sun, 20 Jul 2025 11:36:53 +0000
Message-ID: <426895.patch.6053b0fdf92b@nixpkgs.nixlore.dev>
In-Reply-To: <426895@nixpkgs.nixlore.dev>
References: <426895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426895/commits/6053b0fdf92b34a5be999a2e5fc13f0d3be35719
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tal-noisemaker/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ta/tal-noisemaker/package.nix

diff --git a/pkgs/by-name/ta/tal-noisemaker/package.nix b/pkgs/by-name/ta/tal-noisemaker/package.nix
new file mode 100644
index 000000000000..6bbc5b054eea
--- /dev/null
+++ b/pkgs/by-name/ta/tal-noisemaker/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  freetype,
+  alsa-lib,
+  libatomic_ops,
+
+  installVST3 ? true,
+  installVST2 ? true,
+  installCLAP ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tal-noisemaker";
+  version = "5.0.6";
+
+  src = fetchzip {
+    url = "https://archive.org/download/tal-noise-maker-64-linux-${finalAttrs.version}/TAL-NoiseMaker_64_linux_${finalAttrs.version}.zip";
+    hash = "sha256-p6XUltjdpbCUvsqNmP6tRTIZ+uXC3rloAZoGo7nGrk8=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    freetype
+    alsa-lib
+    libatomic_ops
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd TAL-NoiseMaker
+      ${lib.optionalString installVST3 ''
+        mkdir -p $out/lib/vst3
+        cp TAL-NoiseMaker.vst3 $out/lib/vst3
+      ''}
+
+      ${lib.optionalString installVST2 ''
+        mkdir -p $out/lib/vst
+        cp libTAL-NoiseMaker.so $out/lib/vst
+      ''}
+
+      ${lib.optionalString installCLAP ''
+        mkdir -p $out/lib/clap
+        cp TAL-NoiseMaker.clap $out/lib/clap
+      ''}
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Virtual analog synthesizer";
+    homepage = "https://tal-software.com/products/TAL-NoiseMaker";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+  };
+})
