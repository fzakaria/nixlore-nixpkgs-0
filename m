From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] php86Extensions.decimal: mark broken
Date: Sun, 04 Oct 2026 22:07:58 +0000
Message-ID: <570303.patch.cd3b517ab267@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/cd3b517ab267860b2dc474d9892d0dc6c39a5058
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf6be53e9a1665c8be83c3427b4e2d13df57ddff)
---
 pkgs/development/php-packages/decimal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
index df36f230acef..af0cdce75e13 100644
--- a/pkgs/development/php-packages/decimal/default.nix
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -17,6 +17,7 @@ buildPecl {
   configureFlags = [ "--with-libmpdec-path=${mpdecimal}" ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "Arbitrary-precision decimal arithmetic for PHP";
     homepage = "https://php-decimal.github.io";
     changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${version}";
