From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird-dashboard: fixes 404.html not being served
Date: Thu, 05 Feb 2026 21:59:22 +0000
Message-ID: <487438.patch.d90b78463926@nixpkgs.nixlore.dev>
In-Reply-To: <487438@nixpkgs.nixlore.dev>
References: <487438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487438/commits/d90b78463926318319ffb65dff370c2b482e8f65
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird/dashboard.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
index 3cddb34a8ac0..4efe1f4dfba3 100644
--- a/nixos/modules/services/networking/netbird/dashboard.nix
+++ b/nixos/modules/services/networking/netbird/dashboard.nix
@@ -168,13 +168,12 @@ in
       enable = true;
 
       virtualHosts.${cfg.domain} = {
+        root = cfg.finalDrv;
+
         locations = {
-          "/" = {
-            root = cfg.finalDrv;
-            tryFiles = "$uri $uri.html $uri/ =404";
-          };
+          "/".tryFiles = "$uri $uri.html $uri/ =404";
 
-          "/404.html".extraConfig = ''
+          "= /404.html".extraConfig = ''
             internal;
           '';
         };
