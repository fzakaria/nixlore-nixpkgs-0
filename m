From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/tests/cinnmaon: Also increase virtualisation.resolution
Date: Sat, 14 Nov 2026 08:37:46 +0000
Message-ID: <588021.patch.9c8a30b0bbd8@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/9c8a30b0bbd86019544109a7cda5407b0a80982b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this combination the slick greeter OCR test seems to pass quickly.
---
 nixos/tests/cinnamon.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index da8bf8847a4b..bdd4abd6c68d 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -22,6 +22,10 @@
       services.xserver.displayManager.lightdm.greeters.slick.extraConfig = ''
         enable-hidpi = on
       '';
+      virtualisation.resolution = {
+        x = 1920;
+        y = 1080;
+      };
     };
 
   enableOCR = true;
