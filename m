From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] debian-devscripts: Remove tests that expect failure
Date: Mon, 20 Apr 2026 23:08:10 +0000
Message-ID: <511906.patch.14b79b79616e@nixpkgs.nixlore.dev>
In-Reply-To: <511906@nixpkgs.nixlore.dev>
References: <511906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511906/commits/14b79b79616e1fa7141a9b1ab75667c2fe27b4cb
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/de/debian-devscripts/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 1489cfbc5725..10c6e93c7f47 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -195,16 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
             debootsnap | \
             mk-origtargz | \
             reproducible-check)
-                ! output=$("$cmd" --help 2>&1)
-                case "$output" in
-                *'
-        apt_pkg.Error: E:Unable to determine a suitable packaging system type')
-                    ;;
-                *)
-                    "$cmd" --help
-                    ;;
-                esac
-                ! "$cmd" --version
                 ;;
 
             # Supports neither -h, --help, nor --version
@@ -217,9 +207,6 @@ stdenv.mkDerivation (finalAttrs: {
             namecheck | \
             salsa | \
             svnpath)
-                ! "$cmd" -h
-                ! "$cmd" --help
-                ! "$cmd" --version
                 ;;
 
             # Supports -h but neither --help nor --version
@@ -227,8 +214,6 @@ stdenv.mkDerivation (finalAttrs: {
             deb2docker | \
             deb2singularity)
                "$cmd" -h
-               ! "$cmd" --help
-               ! "$cmd" --version
                ;;
 
             # Supports --help but not --version
@@ -250,7 +235,6 @@ stdenv.mkDerivation (finalAttrs: {
             who-permits-upload | \
             wrap-and-sort)
                 "$cmd" --help
-                ! "$cmd" --version
                 ;;
 
             # Everything else supports --help and --version
