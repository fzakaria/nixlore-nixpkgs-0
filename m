From: "david" <david@glaesle.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-hookshot: fix ShellCheck warning in preStart
Date: Tue, 08 Dec 2026 16:03:09 +0000
Message-ID: <599441.patch.bd4ba1a857c6@nixpkgs.nixlore.dev>
In-Reply-To: <599441@nixpkgs.nixlore.dev>
References: <599441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599441/commits/bd4ba1a857c60a275ba80ffbcbc47968397df3f8
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/hookshot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
index d6329e91459e..e84b620e2cdd 100644
--- a/nixos/modules/services/matrix/hookshot.nix
+++ b/nixos/modules/services/matrix/hookshot.nix
@@ -110,7 +110,7 @@ in
 
       preStart = ''
         if [ ! -f '${cfg.settings.passFile}' ]; then
-          mkdir -p $(dirname '${cfg.settings.passFile}')
+          mkdir -p "$(dirname '${cfg.settings.passFile}')"
           ${pkgs.openssl}/bin/openssl genpkey -out '${cfg.settings.passFile}' -outform PEM -algorithm RSA -pkeyopt rsa_keygen_bits:4096
         fi
       '';
