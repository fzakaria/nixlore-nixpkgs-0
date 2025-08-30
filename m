From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/listmonk: fix db settings type
Date: Sat, 30 Aug 2025 18:52:14 +0000
Message-ID: <438700.patch.df1422e9a4b0@nixpkgs.nixlore.dev>
In-Reply-To: <438700@nixpkgs.nixlore.dev>
References: <438700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438700/commits/df1422e9a4b07ce96130396207f6553a4df1cf7d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/listmonk.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
index 5732467db1bf..fdc06b884eb2 100644
--- a/nixos/modules/services/mail/listmonk.nix
+++ b/nixos/modules/services/mail/listmonk.nix
@@ -36,13 +36,13 @@ let
   '';
 
   databaseSettingsOpts = with lib.types; {
-    freeformType = oneOf [
+    freeformType = attrsOf (oneOf [
       (listOf str)
       (listOf (attrsOf anything))
       str
       int
       bool
-    ];
+    ]);
 
     options = {
       "app.notify_emails" = lib.mkOption {
