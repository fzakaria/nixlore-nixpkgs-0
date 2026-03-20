From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] katana-usb-audio: init at unstable-2026-03-20
Date: Fri, 20 Mar 2026 21:29:13 +0000
Message-ID: <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
In-Reply-To: <501771@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771/commits/c4586962a456856b4fc6a864310d1c38037fa663
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/katana-usb-audio/default.nix        | 51 +++++++++++++++++++
 .../linux/katana-usb-audio/makefile.patch     | 33 ++++++++++++
 pkgs/top-level/linux-kernels.nix              |  6 +++
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/os-specific/linux/katana-usb-audio/default.nix
 create mode 100644 pkgs/os-specific/linux/katana-usb-audio/makefile.patch

diff --git a/pkgs/os-specific/linux/katana-usb-audio/default.nix b/pkgs/os-specific/linux/katana-usb-audio/default.nix
new file mode 100644
index 000000000000..63948da3d495
--- /dev/null
+++ b/pkgs/os-specific/linux/katana-usb-audio/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  udevCheckHook,
+  bash,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "katana-usb-audio";
+  version = "unstable-2026-03-20";
+
+  src = fetchFromGitHub {
+    owner = "mrworf";
+    repo = pname;
+    rev = "73783991f3044602197abd40f37650bdc5f8f030";
+    hash = "sha256-oLpQS0N1IscKPL8QPfMtIQw2bbkIqWdolGQWF7o64Ks=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    udevCheckHook
+  ];
+
+  makeFlags = [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "MODULE_DIR=$(out)/lib/modules/${kernel.modDirVersion}/extras"
+    "UDEV_RULES_DIR=$(out)/etc/udev/rules.d"
+  ];
+
+  patches = [ ./makefile.patch ];
+
+  preBuild = ''
+    substituteInPlace 99-katana-usb-audio.rules \
+     --replace-fail "/bin/sh" "${lib.getExe bash}"
+  '';
+
+  meta = with lib; {
+    description = "Linux kernel driver for the SoundBlaster X Katana USB soundbar";
+    longDescription = ''
+      Replaces the generic snd-usb-audio driver for Creative Labs SoundBlaster X
+      Katana (USB) with a custom ALSA/USB kernel module that correctly handles
+      volume control and audio playback for this device.
+    '';
+    homepage = "https://github.com/mrworf/katana-usb-audio";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.Svenum ];
+    platforms = platforms.linux;
+    broken = kernel.kernelOlder "5.15";
+  };
+}
diff --git a/pkgs/os-specific/linux/katana-usb-audio/makefile.patch b/pkgs/os-specific/linux/katana-usb-audio/makefile.patch
new file mode 100644
index 000000000000..c8989a753605
--- /dev/null
+++ b/pkgs/os-specific/linux/katana-usb-audio/makefile.patch
@@ -0,0 +1,33 @@
+diff --git a/Makefile b/Makefile
+index 031cf07..52f688b 100644
+--- a/Makefile
++++ b/Makefile
+@@ -17,10 +17,9 @@ install: all
+ 	@echo "Installing Katana USB Audio driver..."
+ 	mkdir -p $(MODULE_DIR)
+ 	cp katana_usb_audio.ko $(MODULE_DIR)/
+-	depmod -a
+ 	@echo "Installing udev rule for driver priority..."
++	mkdir -p $(UDEV_RULES_DIR)
+ 	cp 99-katana-usb-audio.rules $(UDEV_RULES_DIR)/
+-	udevadm control --reload-rules
+ 	@echo "Installation complete!"
+ 	@echo ""
+ 	@echo "To load the driver now, run:"
+@@ -35,8 +34,6 @@ uninstall:
+ 	modprobe -r katana_usb_audio 2>/dev/null || true
+ 	rm -f $(MODULE_DIR)/katana_usb_audio.ko
+ 	rm -f $(UDEV_RULES_DIR)/99-katana-usb-audio.rules
+-	depmod -a
+-	udevadm control --reload-rules
+ 	@echo "Uninstall complete!"
+ 
+ dkms-install:
+@@ -53,4 +50,5 @@ dkms-status:
+ 	@echo "DKMS status for katana-usb-audio:"
+ 	@dkms status katana-usb-audio 2>/dev/null || echo "Package not found in DKMS"
+ 
+-.PHONY: all clean install uninstall dkms-install dkms-uninstall dkms-status
+\ No newline at end of file
++.PHONY: all clean install uninstall dkms-install dkms-uninstall dkms-status
++
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 68824bbc5eb8..0a8a4f1676f3 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -432,6 +432,12 @@ in
 
         it87 = callPackage ../os-specific/linux/it87 { };
 
+        katana-usb-audio =
+          if lib.versionAtLeast kernel.version "5.15" then
+            callPackage ../os-specific/linux/katana-usb-audio { }
+          else
+            null;
+
         asus-ec-sensors = callPackage ../os-specific/linux/asus-ec-sensors { };
 
         ena = callPackage ../os-specific/linux/ena { };
