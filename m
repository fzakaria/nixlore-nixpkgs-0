From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: remove usage of recommendedZstdSettings and zstd settings duplication
Date: Wed, 16 Jul 2025 12:21:54 +0000
Message-ID: <425772.patch.0f964599a573@nixpkgs.nixlore.dev>
In-Reply-To: <425772@nixpkgs.nixlore.dev>
References: <425772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425772/commits/0f964599a57346d0408372e4df7652908cac6abe
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 3eaed22f3d35..6eeca99434e1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -171,14 +171,6 @@ let
           quic_bpf on;
         ''}
 
-        ${optionalString cfg.experimentalZstdSettings ''
-          zstd on;
-          zstd_comp_level 9;
-          zstd_min_length 256;
-          zstd_static on;
-          zstd_types ${lib.concatStringsSep " " compressMimeTypes};
-        ''}
-
         ${cfg.config}
 
         ${optionalString (cfg.eventsConfig != "" || cfg.config == "") ''
@@ -250,7 +242,7 @@ let
               ''
             }
 
-            ${optionalString cfg.recommendedZstdSettings ''
+            ${optionalString cfg.experimentalZstdSettings ''
               zstd on;
               zstd_comp_level 9;
               zstd_min_length 256;
