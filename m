From: "Aliaksandr Samatyia" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmateweather: remove unnecessary deletion of icon-theme.cache
Date: Wed, 26 Aug 2026 11:27:58 +0000
Message-ID: <556704.patch.cc451ffb44b5@nixpkgs.nixlore.dev>
In-Reply-To: <556704@nixpkgs.nixlore.dev>
References: <556704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556704/commits/cc451ffb44b500d6b836c27855ca49a9c2f59170
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handled by drop-icon-theme-cache hook
---
 pkgs/by-name/li/libmateweather/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libmateweather/package.nix b/pkgs/by-name/li/libmateweather/package.nix
index 715c88951512..3fbcd6fd0faa 100644
--- a/pkgs/by-name/li/libmateweather/package.nix
+++ b/pkgs/by-name/li/libmateweather/package.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-zoneinfo-dir=${tzdata}/share/zoneinfo"
   ];
 
-  preFixup = "rm -f $out/share/icons/mate/icon-theme.cache";
-
   enableParallelBuilding = true;
 
   passthru.updateScript = gitUpdater {
