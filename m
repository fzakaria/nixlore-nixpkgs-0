From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipp-usb: fix deprecation warning from avahi config
Date: Thu, 22 Oct 2026 16:15:12 +0000
Message-ID: <577437.patch.6717a420cf44@nixpkgs.nixlore.dev>
In-Reply-To: <577437@nixpkgs.nixlore.dev>
References: <577437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577437/commits/6717a420cf446dc8d0b58388060c7ed5aa23d576
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/ipp-usb.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/printing/ipp-usb.nix b/nixos/modules/services/printing/ipp-usb.nix
index 0db2714cbc9a..708eb9743cf2 100644
--- a/nixos/modules/services/printing/ipp-usb.nix
+++ b/nixos/modules/services/printing/ipp-usb.nix
@@ -61,9 +61,10 @@
     services.udev.packages = [ pkgs.ipp-usb ];
     services.avahi = {
       enable = true;
-      publish = {
-        enable = true;
-        userServices = true;
+      settings.publish = {
+        disable-publishing = false;
+        disable-user-service-publishing = false;
+        publish-addresses = true;
       };
     };
     # enable printing and scanning by default, but not required.
