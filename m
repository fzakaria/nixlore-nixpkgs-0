From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] unit: drop `withRuby_3_1` flag
Date: Sun, 12 Oct 2025 16:10:24 +0000
Message-ID: <451385.patch.8b0f4d22b277@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/8b0f4d22b277d1ef133cad3360676fbeb701a643
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby 3.1 has been EOL since March.
---
 pkgs/by-name/un/unit/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
index 5ac7dbc9ab7e..e27248e00a1f 100644
--- a/pkgs/by-name/un/unit/package.nix
+++ b/pkgs/by-name/un/unit/package.nix
@@ -12,8 +12,6 @@
   php82,
   withPerl ? true,
   perl,
-  withRuby_3_1 ? true,
-  ruby_3_1,
   withRuby_3_2 ? false,
   ruby_3_2,
   withSSL ? true,
@@ -58,7 +56,6 @@ stdenv.mkDerivation rec {
   ]
   ++ optional withPHP82 php82-unit
   ++ optional withPerl perl
-  ++ optional withRuby_3_1 ruby_3_1
   ++ optional withRuby_3_2 ruby_3_2
   ++ optional withSSL openssl;
 
@@ -79,7 +76,6 @@ stdenv.mkDerivation rec {
     ${optionalString withPython3 "./configure python --module=python3  --config=python3-config  --lib-path=${python3}/lib"}
     ${optionalString withPHP82 "./configure php    --module=php82    --config=${php82-unit.unwrapped.dev}/bin/php-config --lib-path=${php82-unit}/lib"}
     ${optionalString withPerl "./configure perl   --module=perl     --perl=${perl}/bin/perl"}
-    ${optionalString withRuby_3_1 "./configure ruby   --module=ruby31   --ruby=${ruby_3_1}/bin/ruby"}
     ${optionalString withRuby_3_2 "./configure ruby   --module=ruby32   --ruby=${ruby_3_2}/bin/ruby"}
   '';
 
