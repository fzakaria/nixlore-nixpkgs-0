From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epkowa: fix build with gcc 15
Date: Sat, 03 Jan 2026 15:59:31 +0000
Message-ID: <476634.patch.4b46a387a9f1@nixpkgs.nixlore.dev>
In-Reply-To: <476634@nixpkgs.nixlore.dev>
References: <476634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476634/commits/4b46a387a9f10d1f3d59fcd026ae8a887e5adba4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/476021
---
 pkgs/by-name/ep/epkowa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
index 1f179ab71018..8a994baa8cd2 100644
--- a/pkgs/by-name/ep/epkowa/package.nix
+++ b/pkgs/by-name/ep/epkowa/package.nix
@@ -95,6 +95,8 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--enable-dependency-reduction"
     "--disable-frontend"
+    # fix build with gcc 15
+    "CFLAGS=-std=gnu17"
   ];
 
   postConfigure = ''
