From: "Red_M" <git@red-m.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: Allow multiarch builds to work
Date: Wed, 24 Dec 2025 00:11:23 +0000
Message-ID: <473714.patch.2c9d56b1441e@nixpkgs.nixlore.dev>
In-Reply-To: <473714@nixpkgs.nixlore.dev>
References: <473714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473714/commits/2c9d56b1441e039820352f6121f7437defc3d845
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 261e6a65d9b171b6b9735b6757b08466ca9673e4)
---
 pkgs/by-name/xr/xrizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index 40796824ac14..fc77532e1949 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     mkdir -p $out/lib/xrizer/$platformPath
-    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
+    mv "$out/lib/libxrizer.so" "$out/lib/xrizer/$platformPath/vrclient.so"
   '';
 
   platformPath =
