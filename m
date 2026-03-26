From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos/netbird/dashboard: actually set it up correctly
Date: Thu, 26 Mar 2026 03:02:40 +0000
Message-ID: <503577.patch.de668cb6cb0c@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/de668cb6cb0ce5584bd24a5101b30865c0ce9201
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous fix was incomplete, this is what the upstream Dockerfile does.
---
 nixos/modules/services/networking/netbird/dashboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
index b558ff28c2ad..4efe1f4dfba3 100644
--- a/nixos/modules/services/networking/netbird/dashboard.nix
+++ b/nixos/modules/services/networking/netbird/dashboard.nix
@@ -171,7 +171,7 @@ in
         root = cfg.finalDrv;
 
         locations = {
-          "/".tryFiles = "$uri $uri/ /index.html";
+          "/".tryFiles = "$uri $uri.html $uri/ =404";
 
           "= /404.html".extraConfig = ''
             internal;
