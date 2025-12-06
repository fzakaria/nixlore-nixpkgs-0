From: "mochie~!" <187453775+mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: fix quoting issue in buildPhase
Date: Sat, 06 Dec 2025 05:28:36 +0000
Message-ID: <468331.patch.aafdd0b73998@nixpkgs.nixlore.dev>
In-Reply-To: <468331@nixpkgs.nixlore.dev>
References: <468331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468331/commits/aafdd0b73998f04306ad709b3f0aa6ff275f0951
X-GitHub-Login: mochienya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

caused error when the font family had a space in it
---
 pkgs/by-name/io/iosevka/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 1c0e2abfbcdc..6e3d9e3fda0f 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -121,7 +121,7 @@ buildNpmPackage rec {
     runHook preBuild
 
     # pipe to cat to disable progress bar
-    npm run build --no-update-notifier --targets ttf::$pname -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
+    npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
 
     runHook postBuild
   '';
