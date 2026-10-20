From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipp-usb: make partOf cups
Date: Tue, 20 Oct 2026 20:58:43 +0000
Message-ID: <576548.patch.40f192f2f81d@nixpkgs.nixlore.dev>
In-Reply-To: <576548@nixpkgs.nixlore.dev>
References: <576548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576548/commits/40f192f2f81d2c953e0ba2768b62f667b24702be
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/ipp-usb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/printing/ipp-usb.nix b/nixos/modules/services/printing/ipp-usb.nix
index 0db2714cbc9a..bcc9f568b7d6 100644
--- a/nixos/modules/services/printing/ipp-usb.nix
+++ b/nixos/modules/services/printing/ipp-usb.nix
@@ -13,6 +13,7 @@
   config = lib.mkIf config.services.ipp-usb.enable {
     systemd.services.ipp-usb = {
       description = "Daemon for IPP over USB printer support";
+      partOf = [ "cups.service" ];
       after = [
         "cups.service"
         "avahi-daemon.service"
