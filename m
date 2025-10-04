From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] phpExtensions.openssl-legacy: remove
Date: Sat, 04 Oct 2025 14:59:25 +0000
Message-ID: <448555.patch.a7708d33db94@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/a7708d33db94a928b6ff4c46c1af5c1c6e9506d1
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem used in our tree anymore and openssl_1_1 is dead anyways,
so let's remove this entirely.
---
 pkgs/top-level/php-packages.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index f9180f44b37a..1a78090fc0ff 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -407,6 +407,7 @@ lib.makeScope pkgs.newScope (
       }
       // lib.optionalAttrs config.allowAliases {
         php-spx = throw "php-spx is deprecated, use spx instead";
+        openssl-legacy = throw "openssl-legacy has been removed";
       }
       // (
         # Core extensions
@@ -599,16 +600,6 @@ lib.makeScope pkgs.newScope (
               configureFlags = [ "--with-openssl" ];
               doCheck = false;
             }
-            # This provides a legacy OpenSSL PHP extension
-            # For situations where OpenSSL 3 do not support a set of features
-            # without a specific openssl.cnf file
-            {
-              name = "openssl-legacy";
-              extName = "openssl";
-              buildInputs = [ openssl_1_1 ];
-              configureFlags = [ "--with-openssl" ];
-              doCheck = false;
-            }
             { name = "pcntl"; }
             {
               name = "pdo";
