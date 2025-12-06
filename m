From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nextcloud-talk-desktop: actually use the patchelf that is passed as an argument
Date: Sat, 06 Dec 2025 19:07:18 +0000
Message-ID: <468499.patch.20f91f6298ff@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499/commits/20f91f6298ffeaab679a6f5707525a0d473d4b0b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14a3ca323e16a51ac260f40cd3dc8ac01e40f086)
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 4cbd26a18035..52a6e6f0d247 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -127,7 +127,7 @@ let
     '';
 
     postFixup = ''
-      patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
+      ${lib.getExe patchelf} --add-needed libGL.so.1 --add-needed libEGL.so.1 \
         "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk"
     '';
 
