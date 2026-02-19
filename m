From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 21:13:08 +0000
Message-ID: <492246.patch.a957ab1df2d0@nixpkgs.nixlore.dev>
In-Reply-To: <492246@nixpkgs.nixlore.dev>
References: <492246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492246/commits/a957ab1df2d01c77b8a4f493bb151563195a5b64
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 4f39281009ae..e34c844ba02a 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -185,8 +185,7 @@ let
       mkdir -p $out/share/${pname}/
       cp -R $src/* $out/share/${pname}
 
-      mkdir -p $out/share/pixmaps
-      cp gitkraken.png $out/share/pixmaps/
+      install -Dm444 gitkraken.png $out/share/icons/hicolor/512x512/apps/gitkraken.png
 
       runHook postInstall
     '';
