From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiio-k7-udev-rules: init
Date: Thu, 10 Dec 2026 00:52:06 +0000
Message-ID: <600111.patch.10d91d2389e5@nixpkgs.nixlore.dev>
In-Reply-To: <600111@nixpkgs.nixlore.dev>
References: <600111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600111/commits/10d91d2389e56a424c3c19c1e8609d78012d8db7
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes some default linux handling incomaptibilities with the fiio-k7
dac.

e.g. repeated unnecessary attempts at power cycling the device, audio
failure on system suspend / wake-up
---
 .../by-name/fi/fiio-k7-udev-rules/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fi/fiio-k7-udev-rules/package.nix

diff --git a/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix b/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix
new file mode 100644
index 000000000000..48656c57a56d
--- /dev/null
+++ b/pkgs/by-name/fi/fiio-k7-udev-rules/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  udevCheckHook,
+  writeTextFile,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fiio-k7-udev-rules";
+  version = "0-unstable-2026-12-10";
+
+  nativeBuildInputs = [udevCheckHook];
+  src = writeTextFile {
+    name = "69-fiio-k7.rules";
+    text = ''
+      ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="2972", ATTRS{idProduct}=="0047", TEST=="power/control", ATTR{power/control}="on"
+    '';
+  };
+
+  dontConfigure = true;
+  dontUnpack = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src $out/lib/udev/rules.d/69-fiio-k7.rules
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fiio K7 Dac Udev Rules, To fix power management issues and startup log spam.";
+    longDescription = ''
+      Fiio K7 Dac Udev Rules, Fixes power management for the DAC ensuring they remain on after suspending
+      or booting a computer with the DAC pre-powered on.
+
+      Add this package to `services.udev.extraRules` as well as `boot.initrd.services.udev.rules`
+    '';
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [kruziikrel13];
+  };
+})
