From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] love_0_10: Enable parallel building
Date: Fri, 30 Oct 2026 15:58:11 +0000
Message-ID: <581032.patch.3928f574ed7a@nixpkgs.nixlore.dev>
In-Reply-To: <581032@nixpkgs.nixlore.dev>
References: <581032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581032/commits/3928f574ed7ae2ba53c3f3fe792c920dfc19ee13
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine with 40 cores, default-enabled in love_11 due to CMake.
---
 pkgs/by-name/lo/love_0_10/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/love_0_10/package.nix b/pkgs/by-name/lo/love_0_10/package.nix
index 65df1cdb8115..583f40f3bce5 100644
--- a/pkgs/by-name/lo/love_0_10/package.nix
+++ b/pkgs/by-name/lo/love_0_10/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
     (lib.strings.withFeatureAs true "lua" (if withLuajit then "luajit" else "lua"))
   ];
 
+  enableParallelBuilding = true;
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString withLuajit "-DluaL_reg=luaL_Reg"; # needed since luajit-2.1.0-beta3
 
   meta = {
