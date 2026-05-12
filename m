From: "Rylan Polster" <rylan.polster@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: fix lib.optional misuse in configureFlags
Date: Tue, 12 May 2026 22:12:44 +0000
Message-ID: <519561.patch.ad73c80d33f7@nixpkgs.nixlore.dev>
In-Reply-To: <519561@nixpkgs.nixlore.dev>
References: <519561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519561/commits/ad73c80d33f7a556e52106f2cfd61bf4c7873470
X-GitHub-Login: Rylan12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/openresty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index f527e6a6adb3..8e60573f4a51 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -49,7 +49,7 @@ callPackage ../nginx/generic.nix args rec {
     patchShebangs configure bundle/
   '';
 
-  configureFlags = lib.optional withPostgres [ "--with-http_postgres_module" ];
+  configureFlags = lib.optionals withPostgres [ "--with-http_postgres_module" ];
 
   postInstall = ''
     ln -s $out/luajit/bin/luajit-2.1.ROLLING $out/bin/luajit-openresty
