From: "mochie~!" <187453775+mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: fix quoting issue in buildPhase
Date: Sat, 24 Jan 2026 06:08:08 +0000
Message-ID: <483274.patch.97e92dbe6238@nixpkgs.nixlore.dev>
In-Reply-To: <483274@nixpkgs.nixlore.dev>
References: <483274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483274/commits/97e92dbe6238de9d1f8c83f2432f5990b49f8434
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

caused error when the font family had a space in it

(cherry picked from commit aafdd0b73998f04306ad709b3f0aa6ff275f0951)
---
 pkgs/by-name/io/iosevka/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index b5e9e559e616..e018d96b0e75 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -121,7 +121,7 @@ buildNpmPackage rec {
     runHook preBuild
 
     # pipe to cat to disable progress bar
-    npm run build --no-update-notifier --targets ttf::$pname -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
+    npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
 
     runHook postBuild
   '';
