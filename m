From: "Franek" <contact@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-authentication-service: fix loading of extraConfigFiles
Date: Fri, 10 Jul 2026 15:18:52 +0000
Message-ID: <540397.patch.3063968e161c@nixpkgs.nixlore.dev>
In-Reply-To: <540397@nixpkgs.nixlore.dev>
References: <540397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540397/commits/3063968e161c2d0638147e8d2484833b70df33ea
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/matrix/matrix-authentication-service.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
index 18648d2e3451..4b57643e4090 100644
--- a/nixos/modules/services/matrix/matrix-authentication-service.nix
+++ b/nixos/modules/services/matrix/matrix-authentication-service.nix
@@ -45,9 +45,7 @@ let
       pruned;
   configFile = format.generate "config.yaml" finalSettings;
 
-  extraConfigFiles = lib.imap0 (
-    i: _: "$CREDENTIALS_DIRECTORY/config-${toString i}"
-  ) cfg.extraConfigFiles;
+  extraConfigFiles = lib.imap0 (i: _: "%d/config-${toString i}") cfg.extraConfigFiles;
   runtimeConfig = "/run/matrix-authentication-service/config.yaml";
 in
 {
