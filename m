From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx: Only override stdenv for GCC, not for clang
Date: Fri, 21 Aug 2026 20:03:39 +0000
Message-ID: <555183.patch.ad652ff6366a@nixpkgs.nixlore.dev>
In-Reply-To: <555183@nixpkgs.nixlore.dev>
References: <555183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555183/commits/ad652ff6366a839e6213616b8fcfd0f1cc525cc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure that libpqxx uses the same naming conventions as
everything else on macOS.

(cherry picked from commit 130148d9088e13b5114fbeceb4d625fdb7683ca1)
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
 
