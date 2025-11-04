From: "azey" <me@azey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libmnl: modernize, add azey7f as maintainer
Date: Tue, 04 Nov 2025 02:28:16 +0000
Message-ID: <458321.patch.3f5e8cb94964@nixpkgs.nixlore.dev>
In-Reply-To: <458321@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321/commits/3f5e8cb94964decf7a7d3e74f933ee6085744447
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmnl/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libmnl/package.nix b/pkgs/by-name/li/libmnl/package.nix
index 4c6502e617c0..d43676f1af15 100644
--- a/pkgs/by-name/li/libmnl/package.nix
+++ b/pkgs/by-name/li/libmnl/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libmnl";
   version = "1.0.5";
 
   src = fetchurl {
-    url = "https://netfilter.org/projects/libmnl/files/${pname}-${version}.tar.bz2";
-    sha256 = "09851ns07399rbz0y8slrlmnw3fn1nakr8d37pxjn5gkks8rnjr7";
+    url = "https://netfilter.org/projects/libmnl/files/libmnl-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-J0ubkZ7zFSv7PaOhPJUN1g1uK81UIw/+yimNA7QNBSU=";
   };
 
   meta = {
@@ -19,12 +19,12 @@ stdenv.mkDerivation rec {
       libmnl is a minimalistic user-space library oriented to Netlink developers.
       There are a lot of common tasks in parsing, validating, constructing of both the Netlink
       header and TLVs that are repetitive and easy to get wrong.
-      This library aims to provide simple helpers that allows you to re-use code and to avoid
+      This library aims to provide simple helpers that allow you to re-use code and avoid
       re-inventing the wheel.
     '';
     homepage = "https://netfilter.org/projects/libmnl/index.html";
     license = lib.licenses.lgpl21Plus;
-
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ azey7f ];
   };
-}
+})
