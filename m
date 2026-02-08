From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipw2200-firmware: rename from intel2200BGFirmware
Date: Sun, 08 Feb 2026 11:59:27 +0000
Message-ID: <488294.patch.f60afe7fa887@nixpkgs.nixlore.dev>
In-Reply-To: <488294@nixpkgs.nixlore.dev>
References: <488294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488294/commits/f60afe7fa8874ae55139175a61b26c37790b2e8b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the upstream is since we pull the package from fedora, but
this seems to be how other software repos call the package:
https://repology.org/project/ipw2200-firmware/versions
---
 nixos/modules/hardware/all-firmware.nix       |  2 +-
 .../modules/hardware/network/intel-2200bg.nix |  2 +-
 .../in/intel2200BGFirmware/package.nix        | 40 -------------------
 pkgs/by-name/ip/ipw2200-firmware/package.nix  | 40 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 43 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/in/intel2200BGFirmware/package.nix
 create mode 100644 pkgs/by-name/ip/ipw2200-firmware/package.nix

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index 35e34c305a05..71caa28a35d8 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -73,7 +73,7 @@ in
         with pkgs;
         [
           linux-firmware
-          intel2200BGFirmware
+          ipw2200-firmware
           rtl8192su-firmware
           rt5677-firmware
           rtl8761b-firmware
diff --git a/nixos/modules/hardware/network/intel-2200bg.nix b/nixos/modules/hardware/network/intel-2200bg.nix
index 7a46469033f3..859c54bbe2bd 100644
--- a/nixos/modules/hardware/network/intel-2200bg.nix
+++ b/nixos/modules/hardware/network/intel-2200bg.nix
@@ -27,7 +27,7 @@
 
   config = lib.mkIf config.networking.enableIntel2200BGFirmware {
 
-    hardware.firmware = [ pkgs.intel2200BGFirmware ];
+    hardware.firmware = [ pkgs.ipw2200-firmware ];
 
   };
 
diff --git a/pkgs/by-name/in/intel2200BGFirmware/package.nix b/pkgs/by-name/in/intel2200BGFirmware/package.nix
deleted file mode 100644
index de67d222b3d0..000000000000
--- a/pkgs/by-name/in/intel2200BGFirmware/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "intel2200BGFirmware";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "https://src.fedoraproject.org/repo/pkgs/ipw2200-firmware/ipw2200-fw-${version}.tgz/eaba788643c7cc7483dd67ace70f6e99/ipw2200-fw-${version}.tgz";
-    hash = "sha256-xoGMEcGMwDDVX/g/ZLK62P7vSF53QvhPlKYdgRpiWL0=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m644 ipw2200-bss.fw     $out/lib/firmware/ipw2200-bss.fw
-    install -D -m644 ipw2200-ibss.fw    $out/lib/firmware/ipw2200-ibss.fw
-    install -D -m644 ipw2200-sniffer.fw $out/lib/firmware/ipw2200-sniffer.fw
-    install -D -m644 LICENSE.ipw2200-fw ''${!outputDoc}/share/doc/intel2200BGFirmware/LICENSE
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Firmware for Intel 2200BG cards";
-    homepage = "https://ipw2200.sourceforge.net/firmware.php";
-    license = lib.licenses.unfreeRedistributableFirmware;
-    maintainers = with lib.maintainers; [ sternenseemann ];
-    platforms = lib.platforms.linux;
-    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
-  };
-}
diff --git a/pkgs/by-name/ip/ipw2200-firmware/package.nix b/pkgs/by-name/ip/ipw2200-firmware/package.nix
new file mode 100644
index 000000000000..08ef34705aec
--- /dev/null
+++ b/pkgs/by-name/ip/ipw2200-firmware/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ipw2200-firmware";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "https://src.fedoraproject.org/repo/pkgs/ipw2200-firmware/ipw2200-fw-${version}.tgz/eaba788643c7cc7483dd67ace70f6e99/ipw2200-fw-${version}.tgz";
+    hash = "sha256-xoGMEcGMwDDVX/g/ZLK62P7vSF53QvhPlKYdgRpiWL0=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m644 ipw2200-bss.fw     $out/lib/firmware/ipw2200-bss.fw
+    install -D -m644 ipw2200-ibss.fw    $out/lib/firmware/ipw2200-ibss.fw
+    install -D -m644 ipw2200-sniffer.fw $out/lib/firmware/ipw2200-sniffer.fw
+    install -D -m644 LICENSE.ipw2200-fw ''${!outputDoc}/share/doc/intel2200BGFirmware/LICENSE
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware for Intel 2200BG cards";
+    homepage = "https://ipw2200.sourceforge.net/firmware.php";
+    license = lib.licenses.unfreeRedistributableFirmware;
+    maintainers = with lib.maintainers; [ sternenseemann ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..0b3a7245b99e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -872,6 +872,7 @@ mapAliases {
   incrtcl = throw "'incrtcl' has been renamed to/replaced by 'tclPackages.incrtcl'"; # Converted to throw 2025-10-27
   inotifyTools = throw "'inotifyTools' has been renamed to/replaced by 'inotify-tools'"; # Converted to throw 2025-10-27
   insync-emblem-icons = throw "'insync-emblem-icons' has been removed, use 'insync-nautilus' instead"; # Added 2025-05-14
+  intel2200BGFirmware = warnAlias "'intel2200BGFirmware' has been renamed to 'ipw2200-firmware'" ipw2200-firmware; # Added 2026-02-08
   invalidateFetcherByDrvHash = throw "'invalidateFetcherByDrvHash' has been renamed to/replaced by 'testers.invalidateFetcherByDrvHash'"; # Converted to throw 2025-10-27
   invoiceplane = throw "'invoiceplane' doesn't support non-EOL PHP versions"; # Added 2025-10-03
   ioccheck = throw "ioccheck was dropped since it was unmaintained."; # Added 2025-07-06
