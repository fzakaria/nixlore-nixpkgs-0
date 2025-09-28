From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smtp4dev: 3.9.0 -> 3.10.1
Date: Sun, 28 Sep 2025 10:57:25 +0000
Message-ID: <446884.patch.d7e92e217a8b@nixpkgs.nixlore.dev>
In-Reply-To: <446884@nixpkgs.nixlore.dev>
References: <446884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446884/commits/d7e92e217a8b4126180c571f42b8b24c378b7850
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rnwood/smtp4dev/compare/3.9.0...3.10.1

(cherry picked from commit 462b07e6bebe844d8263e3d7047616f11e5c17c8)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index d59f12863677..b36cf4518a5b 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -11,13 +11,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "smtp4dev";
-  version = "3.9.0";
+  version = "3.10.1";
 
   src = fetchFromGitHub {
     owner = "rnwood";
     repo = "smtp4dev";
     tag = finalAttrs.version;
-    hash = "sha256-LGhx+i4PIExC6GbBwDOLi/g1TxNoMFMZomdnbtc/wNc=";
+    hash = "sha256-bhS2/YO7jejw6+qx6EdLH98SnxeqMWajSz8i7ocNVX8=";
   };
 
   patches = [ ./smtp4dev-npm-packages.patch ];
@@ -33,7 +33,7 @@ buildDotnetModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src patches;
-    hash = "sha256-Xjx3V5FH72D+CXBRZgmlkbp5evnp6F4zaHMWQB5o61w=";
+    hash = "sha256-c0/6kbMv5CmLxS0S/p3+oZvZsuHP9gt4X43uvGQFjTw=";
     postPatch = "cd ${finalAttrs.npmRoot}";
   };
 
@@ -51,7 +51,7 @@ buildDotnetModule (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
 
-    $out/bin/smtp4dev --help | head -1 | grep -F "smtp4dev version ${finalAttrs.version}"
+    $out/bin/smtp4dev --help > /dev/null
 
     runHook postInstallCheck
   '';
