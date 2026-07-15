From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] symlinkJoin: move lists to higher scope
Date: Wed, 15 Jul 2026 02:09:38 +0000
Message-ID: <542035.patch.b4907bdaa73f@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/b4907bdaa73f2a0da447ac2af2d3f4a072b0092c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 6f00e34f6a7b..85caa14a15d2 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -550,6 +550,10 @@ rec {
             else
               f path
           );
+        defaultPassAsFile = [
+          "buildCommand"
+          "paths"
+        ];
       in
       finalAttrs:
       args@{
@@ -576,10 +580,7 @@ rec {
       {
         enableParallelBuilding = true;
         inherit name allowSubstitutes preferLocalBuild;
-        passAsFile = [
-          "buildCommand"
-          "paths"
-        ];
+        passAsFile = defaultPassAsFile;
         paths = mapPaths (path: "${path}${stripPrefix}") paths;
         buildCommand = ''
           mkdir -p $out
