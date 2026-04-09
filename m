From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frigate: set vod_hls_version
Date: Thu, 09 Apr 2026 14:51:31 +0000
Message-ID: <508344.patch.50271477c4a5@nixpkgs.nixlore.dev>
In-Reply-To: <508344@nixpkgs.nixlore.dev>
References: <508344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508344/commits/50271477c4a5a9e6b69f0be0db0d8aa3e19c6af8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nginx warned with the updated vod plugin:

> "vod_hls_version" must be at least 6 when "vod_hls_container_format" is fmp4
---
 nixos/modules/services/video/frigate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index c21be4a189d2..5ecb88bfb8a2 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -640,6 +640,7 @@ in
           listen 127.0.0.1:5000;
 
           # vod settings
+          vod_hls_version 6;
           vod_base_url "";
           vod_segments_base_url "";
           vod_mode mapped;
