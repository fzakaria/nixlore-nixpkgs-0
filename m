From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: use `ssl_encrypted_hello_key` for Angie
Date: Fri, 04 Dec 2026 20:06:17 +0000
Message-ID: <597628.patch.22fd3e6fd289@nixpkgs.nixlore.dev>
In-Reply-To: <597628@nixpkgs.nixlore.dev>
References: <597628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597628/commits/22fd3e6fd28939865eaedd711658c61d78495a9b
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9cff45b1df2d..a767fe7b65d1 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -257,7 +257,9 @@ let
             ''}
 
             ${optionalString cfg.encryptedClientHello.enable ''
-              ssl_ech_file ${cfg.encryptedClientHello.configFile};
+              ${
+                if cfg.package.pname == "angie" then "ssl_encrypted_hello_key" else "ssl_ech_file"
+              } ${cfg.encryptedClientHello.configFile};
             ''}
 
             ${optionalString cfg.recommendedBrotliSettings ''
