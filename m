From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feyngame: fix source reproducibility
Date: Thu, 09 Oct 2025 22:42:26 +0000
Message-ID: <450478.patch.a102c81c16e4@nixpkgs.nixlore.dev>
In-Reply-To: <450478@nixpkgs.nixlore.dev>
References: <450478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450478/commits/a102c81c16e4734f7cf9f8155c35493324ee8d3b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feyngame/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
index 3272bff07a0f..fe636521a114 100644
--- a/pkgs/by-name/fe/feyngame/package.nix
+++ b/pkgs/by-name/fe/feyngame/package.nix
@@ -18,12 +18,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     repo = "FeynGame";
     tag = finalAttrs.version;
     leaveDotGit = true; # the build script uses git log to find last commit date
-    hash = "sha256-PhdspIr0Lnuv4e8bjMEAXnVDK1YVlrI5XI+rP9qXNQ0=";
+    hash = "sha256-ySBEka978jRWRRI6WpKNEfwsB3kZMhOrcotbstTAhzQ=";
+    postFetch = ''
+      git --git-dir=$out/.git log -1 --date=format:"%d.%m.%Y %H:%M:%S" --format="%ad" > $out/.gitdate
+      rm -rf $out/.git
+    '';
   };
 
   postPatch = ''
     patchShebangs buildfile
     substituteInPlace buildfile \
+      --replace-fail 'git log -1 --date=format:"%d.%m.%Y %H:%M:%S" --format="%ad"' 'cat .gitdate' \
       --replace-fail '$Prefix/bin/feyngame %U' 'feyngame %U' \
       --replace-fail '$Prefix/share/pixmaps/fglogo.png' 'fglogo'
   '';
@@ -40,7 +45,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    git
     jdk
     desktop-file-utils
   ];
