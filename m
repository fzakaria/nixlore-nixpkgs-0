From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/writefreely: add openssl to service path.
Date: Tue, 04 Nov 2025 14:12:28 +0000
Message-ID: <458481.patch.fbe6fd7edd1f@nixpkgs.nixlore.dev>
In-Reply-To: <458481@nixpkgs.nixlore.dev>
References: <458481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458481/commits/fbe6fd7edd1f92023e5468a3800161222bd559c0
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 necessary for fediverse federation.
---
 nixos/modules/services/web-apps/writefreely.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index d4146cee067f..4a8ea68942a6 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -20,7 +20,7 @@ let
     optionalString
     ;
 
-  inherit (pkgs) sqlite;
+  inherit (pkgs) sqlite openssl;
 
   format = pkgs.formats.ini {
     mkKeyValue =
@@ -375,6 +375,8 @@ in
       ++ optional isMysqlLocal "mysql.service";
       wantedBy = [ "multi-user.target" ];
 
+      path = [ openssl ];
+
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
