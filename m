From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/szurubooru: nixfmt
Date: Tue, 22 Jul 2025 17:56:48 +0000
Message-ID: <427525.patch.0b7b06b46b2e@nixpkgs.nixlore.dev>
In-Reply-To: <427525@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525/commits/0b7b06b46b2e6a4ab77b618f7a08bbe4b598718e
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index 5fd8776b9b98..a8fb063a770c 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -314,14 +314,13 @@ in
         '';
 
         serviceConfig = {
-          LoadCredential =
-            [
-              "secret:${cfg.server.settings.secretFile}"
-              "database:${cfg.database.passwordFile}"
-            ]
-            ++ (lib.optionals (cfg.server.settings.smtp.passFile != null) [
-              "smtp:${cfg.server.settings.smtp.passFile}"
-            ]);
+          LoadCredential = [
+            "secret:${cfg.server.settings.secretFile}"
+            "database:${cfg.database.passwordFile}"
+          ]
+          ++ (lib.optionals (cfg.server.settings.smtp.passFile != null) [
+            "smtp:${cfg.server.settings.smtp.passFile}"
+          ]);
 
           User = cfg.user;
           Group = cfg.group;
