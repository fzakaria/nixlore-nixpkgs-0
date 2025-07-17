From: "jaschutte" <34577095+jaschutte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mphidflash: init at version 1.8
Date: Thu, 17 Jul 2025 21:26:09 +0000
Message-ID: <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
In-Reply-To: <426213@nixpkgs.nixlore.dev>
References: <426213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426213/commits/f8a133b21b2bc21f7663a21d65a2135012d47a18
X-GitHub-Login: jaschutte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creates a package for mphidflash. Despite mphidflash being an older tool
not really being updated anymore, it remains very useful for flashing
older PIC devices.
---
 pkgs/by-name/mp/mphidflash/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/mp/mphidflash/package.nix

diff --git a/pkgs/by-name/mp/mphidflash/package.nix b/pkgs/by-name/mp/mphidflash/package.nix
new file mode 100644
index 000000000000..02ea1cc64c7b
--- /dev/null
+++ b/pkgs/by-name/mp/mphidflash/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libusb-compat-0_1,
+}:
+
+stdenv.mkDerivation {
+  pname = "mphidflash";
+  version = "1.8-unstable-2020-05-05";
+
+  src = fetchFromGitHub {
+    owner = "AdamLaurie";
+    repo = "mphidflash";
+    rev = "d65bedd3f564a5d91b29e06b4a5885c32780acc5";
+    hash = "sha256-akQjkkbGxkurBifTZuI+iVs8O2i8MM0LgMUYztg5hzE=";
+  };
+
+  nativeBuildInputs = [ libusb-compat-0_1 ];
+
+  buildFlags = [ "mphidflash64" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp binaries/mphidflash-1.8-linux-64 $out/bin/mphidflash
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command-line tool for communicating with Microchips USB HID-Bootloader and downloading new firmware";
+    homepage = "https://github.com/AdamLaurie/mphidflash";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jaschutte ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mphidflash";
+  };
+}
