From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamviewer: use finalAttrs
Date: Tue, 31 Mar 2026 21:59:48 +0000
Message-ID: <505476.patch.b7ee3ad5baa5@nixpkgs.nixlore.dev>
In-Reply-To: <505476@nixpkgs.nixlore.dev>
References: <505476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505476/commits/b7ee3ad5baa5e8f227cf835f39e1faacefcedf0d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamviewer/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index bae0059e6268..51953fad79ee 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -22,7 +22,7 @@
   minizip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "teamviewer";
   # teamviewer itself has not development files but the dev output removes propagated other dev outputs from runtime
   outputs = [
@@ -33,15 +33,15 @@ stdenv.mkDerivation rec {
 
   src =
     let
-      base_url = "https://dl.teamviewer.com/download/linux/version_${lib.versions.major version}x";
+      base_url = "https://dl.teamviewer.com/download/linux/version_${lib.versions.major finalAttrs.version}x";
     in
     {
       x86_64-linux = fetchurl {
-        url = "${base_url}/teamviewer_${version}_amd64.deb";
+        url = "${base_url}/teamviewer_${finalAttrs.version}_amd64.deb";
         hash = "sha256-7QQlGzIr3BBFaur8ycGY0VuYz21cJI+EfCsRuCAr8XA=";
       };
       aarch64-linux = fetchurl {
-        url = "${base_url}/teamviewer_${version}_arm64.deb";
+        url = "${base_url}/teamviewer_${finalAttrs.version}_arm64.deb";
         hash = "sha256-prz3RaeMykgLrK9ai3/ivzRsUFT1dyWP1xymEl3s4eA=";
       };
     }
@@ -164,4 +164,4 @@ stdenv.mkDerivation rec {
       c4patino
     ];
   };
-}
+})
