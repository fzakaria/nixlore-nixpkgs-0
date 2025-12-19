From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchPpdFilesHook: `share/ppds` -> `share/ppd`
Date: Fri, 19 Dec 2025 21:35:43 +0000
Message-ID: <472518.patch.aa39144d46cf@nixpkgs.nixlore.dev>
In-Reply-To: <472518@nixpkgs.nixlore.dev>
References: <472518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472518/commits/aa39144d46cf75167785822076e3769fdf463303
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an oversight in commit
335a9083b02d2a7034dd98c8641f019e85e50426 .
The Wikipedia article referenced there
https://en.wikipedia.org/wiki/PostScript_Printer_Description#CUPS
clearly states that ppd file locations are
`/usr/share/ppd/` or `/usr/share/cups/model/`.
Even the version of that article
from that commit's time says so.
I don't know what dark force made me consistently
change that to `/usr/share/ppds/`.  *sigh*.

(cherry picked from commit 47773e13ef5f3cc75f9854e073863a5e73cd2236)
---
 pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh | 6 +++---
 pkgs/by-name/pa/patchPpdFilesHook/test.nix          | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
index 822714636415..ad86cc7aac50 100644
--- a/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
+++ b/pkgs/by-name/pa/patchPpdFilesHook/patch-ppd-hook.sh
@@ -5,7 +5,7 @@ fixupOutputHooks+=(_patchPpdFileCommands4fixupOutputHooks)
 # Install a hook for the `fixupPhase`:
 # If the variable `ppdFileCommands` contains a list of
 # executable names, the hook calls `patchPpdFileCommands`
-# on each output's `/share/cups/model` and `/share/ppds`
+# on each output's `/share/cups/model` and `/share/ppd`
 # directories in order to replace calls to those executables.
 
 _patchPpdFileCommands4fixupOutputHooks () {
@@ -13,8 +13,8 @@ _patchPpdFileCommands4fixupOutputHooks () {
     if [[ -d $prefix/share/cups/model ]]; then
         patchPpdFileCommands "$prefix/share/cups/model" $ppdFileCommands
     fi
-    if [[ -d $prefix/share/ppds ]]; then
-        patchPpdFileCommands "$prefix/share/ppds" $ppdFileCommands
+    if [[ -d $prefix/share/ppd ]]; then
+        patchPpdFileCommands "$prefix/share/ppd" $ppdFileCommands
     fi
 }
 
diff --git a/pkgs/by-name/pa/patchPpdFilesHook/test.nix b/pkgs/by-name/pa/patchPpdFilesHook/test.nix
index ae49114a296a..9ee1feb9f22d 100644
--- a/pkgs/by-name/pa/patchPpdFilesHook/test.nix
+++ b/pkgs/by-name/pa/patchPpdFilesHook/test.nix
@@ -33,10 +33,10 @@ stdenv.mkDerivation {
   ppdFileCommands = [ "cmp" ];
   preFixup = ''
     install -D "${input}" "${placeholder "out"}/share/cups/model/test.ppd"
-    install -D "${input}" "${placeholder "out"}/share/ppds/test.ppd"
+    install -D "${input}" "${placeholder "out"}/share/ppd/test.ppd"
   '';
   postFixup = ''
     diff --color --report-identical-files "${output}" "${placeholder "out"}/share/cups/model/test.ppd"
-    diff --color --report-identical-files "${output}" "${placeholder "out"}/share/ppds/test.ppd"
+    diff --color --report-identical-files "${output}" "${placeholder "out"}/share/ppd/test.ppd"
   '';
 }
