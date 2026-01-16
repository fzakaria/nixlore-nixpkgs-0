From: "Carlen White" <WhiterSuburban+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: update example config
Date: Fri, 16 Jan 2026 17:15:38 +0000
Message-ID: <480758.patch.20d418693a97@nixpkgs.nixlore.dev>
In-Reply-To: <480758@nixpkgs.nixlore.dev>
References: <480758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480758/commits/20d418693a9767fee321aa5eb41a05c6a21bcd83
X-GitHub-Login: WhiteHusky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wivrn changed how encoders are specified, plus wlx-overlay-s being
superceded by wayvr, so the documentation is updated to reflect that.

Grammar check by co-author.

Co-authored-by: Maevi <me@azey.net>
---
 nixos/modules/services/video/wivrn.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 5508a51137c3..173e3228e96a 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -131,19 +131,24 @@ in
           default = { };
           example = literalExpression ''
             {
-              scale = 0.5;
-              bitrate = 100000000;
-              encoders = [
+              # upstream recommends not specifying an encoder unless you have a good reason.
+
+              # left eye, hardware; right eye, software; transparency, hardware
+              encoder = [
+                {
+                  encoder = "vulkan";
+                  codec = "h265";
+                }
                 {
-                  encoder = "nvenc";
+                  encoder = "x264";
                   codec = "h264";
-                  width = 1.0;
-                  height = 1.0;
-                  offset_x = 0.0;
-                  offset_y = 0.0;
+                }
+                {
+                  encoder = "vulkan";
+                  codec = "h265";
                 }
               ];
-              application = [ pkgs.wlx-overlay-s ];
+              application = [ pkgs.wayvr ];
             }
           '';
         };
