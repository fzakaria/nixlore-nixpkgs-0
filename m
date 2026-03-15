From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: fix PWA manifest URLs
Date: Sun, 15 Mar 2026 04:17:30 +0000
Message-ID: <499984.patch.21de3fffd7b0@nixpkgs.nixlore.dev>
In-Reply-To: <499984@nixpkgs.nixlore.dev>
References: <499984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499984/commits/21de3fffd7b0b3759e0cd76c0db6dc6c115c7ff5
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index c21be4a189d2..74dce3372825 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -623,6 +623,10 @@ in
               add_header Cache-Control "public";
               default_type application/json;
               proxy_set_header Accept-Encoding "";
+              sub_filter_once off;
+              sub_filter_types application/manifest+json;
+              sub_filter '"start_url": "/BASE_PATH/"' '"start_url" : "$http_x_ingress_path/"';
+              sub_filter '"src": "/BASE_PATH/' '"src": "$http_x_ingress_path/';
             '';
           };
           "/" = {
