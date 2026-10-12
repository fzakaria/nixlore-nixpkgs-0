From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/61] nixos/openvpn: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:37 +0000
Message-ID: <573038.patch.e1b48d527d8c@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/e1b48d527d8c880f833619d4f89ceecadf3186d1
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-openvpn.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 450cff92440c..d221a2c85827 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -59,14 +59,6 @@ in
 
     # Add openvpn and ip binaries to the initrd
     # The shared libraries are required for DNS resolution
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.openvpn}/bin/openvpn
-      copy_bin_and_libs ${pkgs.iproute2}/bin/ip
-
-      cp -pv ${pkgs.glibc}/lib/libresolv.so.2 $out/lib
-      cp -pv ${pkgs.glibc}/lib/libnss_dns.so.2 $out/lib
-    '';
-
     boot.initrd.systemd.storePaths = [
       "${pkgs.openvpn}/bin/openvpn"
       "${pkgs.iproute2}/bin/ip"
@@ -79,14 +71,6 @@ in
     };
 
     # openvpn --version would exit with 1 instead of 0
-    boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
-      $out/bin/openvpn --show-gateway
-    '';
-
-    boot.initrd.network.postCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      openvpn /etc/initrd.ovpn &
-    '';
-
     boot.initrd.systemd.services.openvpn = {
       wantedBy = [ "initrd.target" ];
       path = [ pkgs.iproute2 ];
