From: "Brendan Taylor" <bct@diffeq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: services.karakeep.browser.enable requires fonts.fontconfig.enable
Date: Tue, 08 Sep 2026 18:46:05 +0000
Message-ID: <561371.patch.c8ac8e0c1344@nixpkgs.nixlore.dev>
In-Reply-To: <561371@nixpkgs.nixlore.dev>
References: <561371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561371/commits/c8ac8e0c13440fdbcf547a5a221c2a27e91998ce
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If fontconfig is not enabled, the browser service will crash with a
message like:

    FATAL:third_party/skia/src/ports/SkFontMgr_FontConfigInterface.cpp:163 Not implemented.
---
 nixos/modules/services/web-apps/karakeep.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 7d6589fa7bac..c0dd4854ce08 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -222,6 +222,10 @@ in
         RestrictRealtime = true;
       };
     };
+
+    # If Fontconfig is not enabled, the browser service will crash with a message like:
+    # FATAL:third_party/skia/src/ports/SkFontMgr_FontConfigInterface.cpp:163 Not implemented.
+    fonts.fontconfig.enable = lib.mkIf cfg.browser.enable true;
   };
 
   meta = {
