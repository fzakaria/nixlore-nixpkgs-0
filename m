From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: Add comment to nginx general config referring to frigate
Date: Fri, 07 Nov 2025 16:50:18 +0000
Message-ID: <459512.patch.37848f404ba5@nixpkgs.nixlore.dev>
In-Reply-To: <459512@nixpkgs.nixlore.dev>
References: <459512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459512/commits/37848f404ba5ce0c17ff3c5b12ebe4f76573477b
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way one can see which package/config it is that e.g. opens port
1935.
---
 nixos/modules/services/video/frigate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5d8d92b5cae8..efe9abd37a01 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -637,6 +637,7 @@ in
         '';
       };
       appendConfig = ''
+        # frigate
         rtmp {
             server {
                 listen 1935;
@@ -653,6 +654,7 @@ in
         }
       '';
       appendHttpConfig = ''
+        # frigate
         map $sent_http_content_type $should_not_cache {
           'application/json' 0;
           default 1;
