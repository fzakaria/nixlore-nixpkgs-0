From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] unit: drop `withRuby_3_2` flag
Date: Sun, 12 Oct 2025 16:10:30 +0000
Message-ID: <451385.patch.a36781b5167a@nixpkgs.nixlore.dev>
In-Reply-To: <451385@nixpkgs.nixlore.dev>
References: <451385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451385/commits/a36781b5167afecda0f9af66678bae3403404226
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby 3.2 will go EOL during the Nixpkgs 25.11 release cycle.
---
 pkgs/by-name/un/unit/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/un/unit/package.nix b/pkgs/by-name/un/unit/package.nix
index e27248e00a1f..eb3841fbac71 100644
--- a/pkgs/by-name/un/unit/package.nix
+++ b/pkgs/by-name/un/unit/package.nix
@@ -12,8 +12,6 @@
   php82,
   withPerl ? true,
   perl,
-  withRuby_3_2 ? false,
-  ruby_3_2,
   withSSL ? true,
   openssl ? null,
   withIPv6 ? true,
@@ -56,7 +54,6 @@ stdenv.mkDerivation rec {
   ]
   ++ optional withPHP82 php82-unit
   ++ optional withPerl perl
-  ++ optional withRuby_3_2 ruby_3_2
   ++ optional withSSL openssl;
 
   configureFlags = [
@@ -76,7 +73,6 @@ stdenv.mkDerivation rec {
     ${optionalString withPython3 "./configure python --module=python3  --config=python3-config  --lib-path=${python3}/lib"}
     ${optionalString withPHP82 "./configure php    --module=php82    --config=${php82-unit.unwrapped.dev}/bin/php-config --lib-path=${php82-unit}/lib"}
     ${optionalString withPerl "./configure perl   --module=perl     --perl=${perl}/bin/perl"}
-    ${optionalString withRuby_3_2 "./configure ruby   --module=ruby32   --ruby=${ruby_3_2}/bin/ruby"}
   '';
 
   passthru.tests = {
