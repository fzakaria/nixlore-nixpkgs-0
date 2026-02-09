From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird-dashboard: fixes 404.html not being served
Date: Mon, 09 Feb 2026 18:30:58 +0000
Message-ID: <488822.patch.6ca3e49f7bb7@nixpkgs.nixlore.dev>
In-Reply-To: <488822@nixpkgs.nixlore.dev>
References: <488822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488822/commits/6ca3e49f7bb7d6da0fa393cf31bcc61d1d409158
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d90b78463926318319ffb65dff370c2b482e8f65)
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
