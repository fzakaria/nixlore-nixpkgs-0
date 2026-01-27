From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/38] nixos/run0: add a shebang to the run0 sudo-alias script
Date: Tue, 27 Jan 2026 15:20:01 +0000
Message-ID: <484408.patch.85d1295e040b@nixpkgs.nixlore.dev>
In-Reply-To: <484408@nixpkgs.nixlore.dev>
References: <484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484408/commits/85d1295e040b5ab420e51f7efda4352a7106facb
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/run0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
index 430c03706063..22296a76c95e 100644
--- a/nixos/modules/security/run0.nix
+++ b/nixos/modules/security/run0.nix
@@ -8,7 +8,7 @@
 let
   cfg = config.security.run0;
 
-  sudoAlias = pkgs.writeScriptBin "sudo" ''
+  sudoAlias = pkgs.writeShellScriptBin "sudo" ''
     if [[ "$1" == -* ]]; then
       echo "This script is a sudo-alias to systemd's run0 and does not support any sudo parameters."
       exit 1
