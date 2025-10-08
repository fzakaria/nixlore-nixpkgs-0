From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-app-lab: init at 0.1.23
Date: Wed, 08 Oct 2025 22:32:18 +0000
Message-ID: <450097.patch.70c8b4aa0f41@nixpkgs.nixlore.dev>
In-Reply-To: <450097@nixpkgs.nixlore.dev>
References: <450097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450097/commits/70c8b4aa0f41a53831993ff91ae6122b60abcacd
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-app-lab/package.nix | 52 +++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ar/arduino-app-lab/package.nix

diff --git a/pkgs/by-name/ar/arduino-app-lab/package.nix b/pkgs/by-name/ar/arduino-app-lab/package.nix
new file mode 100644
index 000000000000..6188b41a5f1c
--- /dev/null
+++ b/pkgs/by-name/ar/arduino-app-lab/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  webkitgtk_4_1,
+  gtk3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "arduino-app-lab";
+  version = "0.1.23";
+  src = fetchurl {
+    url = "https://downloads.arduino.cc/app-lab-release/ArduinoAppLab_${finalAttrs.version}_Linux_x86-64.tar.gz";
+    hash = "sha256-0Sw/xdC/sh2iXsOJrvfVuTMFMM7FCnH8qF4GuuNk0Uk=";
+  };
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    webkitgtk_4_1
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ./arduino-app-lab $out/bin/arduino-app-lab
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A powerful visual environment for managing your UNO Q board";
+    longDescription = ''
+      Combine prebuilt modules, called Bricks, with AI models to define your board’s behavior with ease.
+      App Lab supports both classic C++ sketches via the Arduino IDE and Python,
+      giving you full flexibility to develop the way you prefer.
+    '';
+    mainProgram = "arduino-app-lab";
+    homepage = "https://www.arduino.cc/en/software/#app-lab-section";
+    downloadPage = "https://www.arduino.cc/en/software/#app-lab-section";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
