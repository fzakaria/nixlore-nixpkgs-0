From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] summoning-pixel-dungeon: use replaceVars instead of substitute
Date: Tue, 01 Dec 2026 00:00:08 +0000
Message-ID: <595864.patch.3db32c9929ca@nixpkgs.nixlore.dev>
In-Reply-To: <595864@nixpkgs.nixlore.dev>
References: <595864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595864/commits/3db32c9929cadb09cd45a971319a913ead06b362
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../summoning-pixel-dungeon/default.nix               | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/summoning-pixel-dungeon/default.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/summoning-pixel-dungeon/default.nix
index c6d551f18608..999eba819276 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/summoning-pixel-dungeon/default.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/summoning-pixel-dungeon/default.nix
@@ -2,7 +2,7 @@
   callPackage,
   fetchFromGitHub,
   fetchpatch,
-  substitute,
+  replaceVars,
 }:
 
 callPackage ../generic.nix rec {
@@ -18,14 +18,7 @@ callPackage ../generic.nix rec {
   };
 
   patches = [
-    (substitute {
-      src = ./disable-git-version.patch;
-      substitutions = [
-        "--subst-var-by"
-        "version"
-        version
-      ];
-    })
+    (replaceVars ./disable-git-version.patch { inherit version; })
     # FIXME: Remove after next release
     (fetchpatch {
       name = "Update-desktop-build-script-for-Gradle-7.0+";
