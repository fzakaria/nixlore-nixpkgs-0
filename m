From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] symlinkJoin: undo eta-expansion of `mapPaths`
Date: Tue, 10 Feb 2026 22:48:32 +0000
Message-ID: <489233.patch.72b1b02a6b80@nixpkgs.nixlore.dev>
In-Reply-To: <489233@nixpkgs.nixlore.dev>
References: <489233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489233/commits/72b1b02a6b8092d61e1632188f52075b42512b1f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 12f0482da90a..a27deb49740f 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -576,7 +576,6 @@ rec {
     constructDrv = stdenvNoCC.mkDerivation;
 
     excludeDrvArgNames = [
-      "name"
       "postBuild"
       "stripPrefix"
       "paths"
@@ -606,7 +605,7 @@ rec {
       '';
       let
         mapPaths =
-          f: paths:
+          f:
           map (
             path:
             if path == null then
@@ -615,7 +614,7 @@ rec {
               mapPaths f path
             else
               f path
-          ) paths;
+          );
       in
       {
         enableParallelBuilding = true;
