From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ifstate: wait for udev to settle
Date: Sun, 09 Nov 2025 15:17:32 +0000
Message-ID: <460075.patch.3e3c37a7dcfc@nixpkgs.nixlore.dev>
In-Reply-To: <460075@nixpkgs.nixlore.dev>
References: <460075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460075/commits/3e3c37a7dcfc0ee5f1ea89d1ead1fedc9f230c01
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because ifstate is not a daemon it can not cope with devices becoming available late

https://github.com/systemd/systemd/blob/d8e38d4aaac23cb27cc7e0f410449c3a6034db4f/units/systemd-udev-settle.service#L10-L12
> This service can dynamically be pulled-in by legacy services which
> cannot reliably cope with dynamic device configurations, and wrongfully
> expect a populated /dev during bootup.
---
 nixos/modules/services/networking/ifstate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index 41997a039ec0..0528000d26ac 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -69,7 +69,7 @@ let
   # https://github.com/systemd/systemd/blob/main/units/systemd-networkd.service.in
   commonServiceConfig = {
     after = [
-      "systemd-udevd.service"
+      "systemd-udev-settle.service"
       "network-pre.target"
       "systemd-sysusers.service"
       "systemd-sysctl.service"
