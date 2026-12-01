From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: use openssl that exists
Date: Tue, 01 Dec 2026 17:50:30 +0000
Message-ID: <596202.patch.46b59bff4b37@nixpkgs.nixlore.dev>
In-Reply-To: <596202@nixpkgs.nixlore.dev>
References: <596202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596202/commits/46b59bff4b37109b6472ae137e942adfcb642c75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 820a2c60b45acd525d27f813fa4e04c834aa0c5d)
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0df9b6b3f433..f858f5c926b6 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1627,7 +1627,7 @@ in
                   ''
                     (
                       umask 077
-                      ${lib.getExe pkgs.openssl_4_0} ech \
+                      ${lib.getExe pkgs.openssl_4_1} ech \
                         -public_name "${cfg.encryptedClientHello.publicName}" \
                         -out "${cfg.encryptedClientHello.configFile}"
                     )
