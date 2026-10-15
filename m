From: "levonk" <277861+levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluidvoice: init at 1.6.11
Date: Thu, 15 Oct 2026 21:29:42 +0000
Message-ID: <574617.patch.68f757f629d9@nixpkgs.nixlore.dev>
In-Reply-To: <574617@nixpkgs.nixlore.dev>
References: <574617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574617/commits/68f757f629d90995fa3439c5eb167a648f80bc83
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluidvoice/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fl/fluidvoice/package.nix

diff --git a/pkgs/by-name/fl/fluidvoice/package.nix b/pkgs/by-name/fl/fluidvoice/package.nix
new file mode 100644
index 000000000000..199e8d76cb60
--- /dev/null
+++ b/pkgs/by-name/fl/fluidvoice/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fluidvoice";
+  version = "1.6.11";
+
+  src = fetchurl {
+    url = "https://github.com/altic-dev/FluidVoice/releases/download/v${finalAttrs.version}/Fluid-oss-${finalAttrs.version}.zip";
+    hash = "sha256-/AiOhFdMHcPc0Tovs+goxBfbQ3P4h3uyZzM/sl05SdI=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  # The upstream .app is Developer-ID-signed and notarized; preserve it
+  # byte-for-byte so the signature stays valid.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications $out/bin
+    cp -R FluidVoice.app $out/Applications/
+    ln -s $out/Applications/FluidVoice.app/Contents/MacOS/FluidVoice $out/bin/fluidvoice
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open source voice-to-text dictation app for macOS with on-device AI enhancement";
+    homepage = "https://github.com/altic-dev/FluidVoice";
+    changelog = "https://github.com/altic-dev/FluidVoice/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.levonk ];
+    mainProgram = "fluidvoice";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
