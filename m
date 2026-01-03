From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nextcloud-talk-desktop: actually use the patchelf that is passed as an argument
Date: Sat, 03 Jan 2026 20:22:46 +0000
Message-ID: <476689.patch.1dc8d954521b@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/1dc8d954521b6d5a73bc26a8165299b32bd43fda
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14a3ca323e16a51ac260f40cd3dc8ac01e40f086)
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 4c5efe8d1a8d..8e26b1501dee 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = ''
-    patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
+    ${lib.getExe patchelf} --add-needed libGL.so.1 --add-needed libEGL.so.1 \
       "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk"
   '';
 
