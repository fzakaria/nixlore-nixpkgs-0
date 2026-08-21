From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] joplin-desktop: unpin nodejs
Date: Fri, 21 Aug 2026 19:39:08 +0000
Message-ID: <555177.patch.270adf67b82d@nixpkgs.nixlore.dev>
In-Reply-To: <555177@nixpkgs.nixlore.dev>
References: <555177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555177/commits/270adf67b82da079efd29e6ade390baa45e84401
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index e10c21ccede3..373ff8ac9261 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  nodejs_22,
+  nodejs,
   makeDesktopItem,
   copyDesktopItems,
   makeWrapper,
@@ -26,9 +26,7 @@
 }:
 
 let
-  # nodejs pin should be obsolete once #522655 is in master
-  nodejs = nodejs_22;
-  yarn-berry = yarn-berry_4.override { inherit nodejs; };
+  yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
 in
