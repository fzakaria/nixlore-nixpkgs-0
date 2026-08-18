From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnatPackages.gnatcoll-*(db): update substituteInPlace
Date: Tue, 18 Aug 2026 00:37:00 +0000
Message-ID: <553760.patch.8f2259054d52@nixpkgs.nixlore.dev>
In-Reply-To: <553760@nixpkgs.nixlore.dev>
References: <553760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553760/commits/8f2259054d52b0c268907cd1f579185963723fd3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces --replace with --replace-fail.
Per https://github.com/NixOS/nixpkgs/issues/356002
---
 pkgs/development/ada-modules/gnatcoll/db.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix
index 5d9ac5a59e22..3048f4448097 100644
--- a/pkgs/development/ada-modules/gnatcoll/db.nix
+++ b/pkgs/development/ada-modules/gnatcoll/db.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   # as we usually do in nixpkgs where possible
   postPatch = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
     for f in gnatcoll_db2ada/Makefile gnatinspect/Makefile; do
-      substituteInPlace "$f" --replace "=static" "=relocatable"
+      substituteInPlace "$f" --replace-fail "=static" "=relocatable"
     done
   '';
 
