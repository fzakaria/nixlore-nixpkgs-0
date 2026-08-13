From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: Only override stdenv for GCC, not for clang
Date: Thu, 13 Aug 2026 17:30:55 +0000
Message-ID: <552359.patch.130148d9088e@nixpkgs.nixlore.dev>
In-Reply-To: <552359@nixpkgs.nixlore.dev>
References: <552359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552359/commits/130148d9088e13b5114fbeceb4d625fdb7683ca1
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure that libpqxx uses the same naming conventions as
everything else on macOS.
---
 pkgs/by-name/li/libpqxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index 7d35abc29f8c..c4f4d32d34e5 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -12,7 +12,7 @@
 
 # Work around issue reported in https://github.com/NixOS/nixpkgs/issues/476278.
 # Should be solved when libpqxx 8.x is released.
-gcc14Stdenv.mkDerivation (finalAttrs: {
+(if stdenv.cc.isGNU then gcc14Stdenv else stdenv).mkDerivation (finalAttrs: {
   pname = "libpqxx";
   version = "7.10.7";
 
