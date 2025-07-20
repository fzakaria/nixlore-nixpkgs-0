From: "kxxt" <rsworktech@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanboard, pixelfed, slskd: replace forceHttps with forceSSL
Date: Sun, 20 Jul 2025 14:46:10 +0000
Message-ID: <426951.patch.d958ececfc13@nixpkgs.nixlore.dev>
In-Reply-To: <426951@nixpkgs.nixlore.dev>
References: <426951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426951/commits/d958ececfc1316a909b167e017f8e0cfbc85eee5
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`forceSSL` is the correct way for enforcing HTTPS for nginx virtual
host.
---
 nixos/modules/services/web-apps/kanboard.nix | 2 +-
 nixos/modules/services/web-apps/pixelfed.nix | 2 +-
 nixos/modules/services/web-apps/slskd.nix    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
index e422c3191cbb..469abf298a3e 100644
--- a/nixos/modules/services/web-apps/kanboard.nix
+++ b/nixos/modules/services/web-apps/kanboard.nix
@@ -76,7 +76,7 @@ in
       example = lib.literalExpression ''
         {
           enableACME = true;
-          forceHttps = true;
+          forceSSL = true;
         }
       '';
     };
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index c20947aa6f87..ea9b412de16d 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -140,7 +140,7 @@ in
               "pics.''${config.networking.domain}"
             ];
             enableACME = true;
-            forceHttps = true;
+            forceSSL = true;
           }
         '';
         description = ''
diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index e9a78f3afe9f..3b99fe8a6adf 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -45,7 +45,7 @@ in
         example = lib.literalExpression ''
           {
             enableACME = true;
-            forceHttps = true;
+            forceSSL = true;
           }
         '';
         description = ''
