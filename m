From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 339 -> 340
Date: Fri, 27 Nov 2026 22:13:16 +0000
Message-ID: <594358.patch.42bbcd46c4b6@nixpkgs.nixlore.dev>
In-Reply-To: <594358@nixpkgs.nixlore.dev>
References: <594358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594358/commits/42bbcd46c4b619260aa716c4ad497e3af4fb82fc
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://diffoscope.org/news/diffoscope-340-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 1cbad9609c6a..3f505200eaef 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -23,7 +23,6 @@
   e2fsprogs,
   enableBloat ? true,
   enjarify,
-  fetchpatch,
   fetchurl,
   ffmpeg,
   file,
@@ -113,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "339";
+  version = "340";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-57jsc5s2kP/nfy73t+GxTrZ6ZI0OxwXPRWiQncysfjI=";
+    hash = "sha256-4LP5n/SkYg0BxJzW3jonjv9t9lR7hy3UxbHg0dxki1U=";
   };
 
   outputs = [
@@ -128,11 +127,6 @@ python.pkgs.buildPythonApplication rec {
 
   patches = [
     ./ignore_links.patch
-    (fetchpatch {
-      name = "Handle-GHC-snapshot-versions-correctly.patch";
-      url = "https://salsa.debian.org/reproducible-builds/diffoscope/-/commit/33826eb6d0cbc4bec0b6aa53b1d2f041fb54a51f.patch";
-      hash = "sha256-lqZLUq/U6/5qaRT1tkHS21qZ5m2Zv7waDZY9fwsMV1A=";
-    })
   ];
 
   postPatch = ''
