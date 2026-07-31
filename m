From: "encode42" <me@encode42.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: fix build
Date: Fri, 31 Jul 2026 08:36:35 +0000
Message-ID: <547683.patch.04b8fc059f37@nixpkgs.nixlore.dev>
In-Reply-To: <547683@nixpkgs.nixlore.dev>
References: <547683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547683/commits/04b8fc059f37373773f7c23051d0995412f3696e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `wrapGApp` on executable rather than `wrapGAppsHook` to prevent future build failures due to hook changes

(cherry picked from commit 183da9734f3091bc8284cef5bd32a46b5b70627c)
---
 pkgs/by-name/mo/modrinth-app/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 7772da261cd1..101823c808b9 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -91,7 +91,7 @@ symlinkJoin {
 
     glibPostInstallHook
     gappsWrapperArgsHook
-    wrapGAppsHook
+    wrapGApp "$out/bin/ModrinthApp"
   '';
 
   meta = {
