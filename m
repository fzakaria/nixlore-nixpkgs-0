From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patchPpdFilesHook: use `getExe'` in test
Date: Fri, 19 Dec 2025 21:35:44 +0000
Message-ID: <472518.patch.4caa2231851c@nixpkgs.nixlore.dev>
In-Reply-To: <472518@nixpkgs.nixlore.dev>
References: <472518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472518/commits/4caa2231851cd09392f2ca19e26566e4a73c02d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39dc238759bbc151d2c9e2506552c2c779d6a911)
---
 pkgs/by-name/pa/patchPpdFilesHook/test.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/patchPpdFilesHook/test.nix b/pkgs/by-name/pa/patchPpdFilesHook/test.nix
index 9ee1feb9f22d..30a8b62ff743 100644
--- a/pkgs/by-name/pa/patchPpdFilesHook/test.nix
+++ b/pkgs/by-name/pa/patchPpdFilesHook/test.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   replaceVars,
   diffutils,
   stdenv,
@@ -6,6 +7,8 @@
 }:
 
 let
+  inherit (lib.meta) getExe';
+
   input = replaceVars ./test.ppd {
     keep = "cmp";
     patch = "cmp";
@@ -15,9 +18,9 @@ let
 
   output = replaceVars ./test.ppd {
     keep = "cmp";
-    patch = "${diffutils}/bin/cmp";
+    patch = getExe' diffutils "cmp";
     pathkeep = "/bin/cmp";
-    pathpatch = "${diffutils}/bin/cmp";
+    pathpatch = getExe' diffutils "cmp";
   };
 in
 
