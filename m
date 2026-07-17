From: "encode42" <me@encode42.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: fix build
Date: Fri, 17 Jul 2026 04:32:18 +0000
Message-ID: <542808.patch.183da9734f30@nixpkgs.nixlore.dev>
In-Reply-To: <542808@nixpkgs.nixlore.dev>
References: <542808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542808/commits/183da9734f3091bc8284cef5bd32a46b5b70627c
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `wrapGApp` on executable rather than `wrapGAppsHook` to prevent future build failures due to hook changes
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
