From: "Sean Whitton" <spwhitton@spwhitton.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bintools-wrapper: ld-wrapper: Fix symlink resolution loop
Date: Thu, 24 Sep 2026 11:38:46 +0000
Message-ID: <566486.patch.99c741d20423@nixpkgs.nixlore.dev>
In-Reply-To: <566486@nixpkgs.nixlore.dev>
References: <566486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566486/commits/99c741d20423b470ccd3e958a4064c3e28563bad
X-GitHub-Login: spwhitton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code to address issue #454199 was always broken, it would seem.

Since #472652, -L arguments to the linker consisting of symlinks that point
outside the store were all dropped; now they reach RPATH.

Assisted-by: Anthropic Claude Fable 5
Assisted-by: Anthropic Claude Fable 5.1
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index ae76e7a223f7..69e074740c04 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -212,14 +212,21 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
         else
             continue
         fi
+        symlinkDepth=0
         while [ -z "${rpaths[$dir]:-}" ] && [[ "$dir" != "${NIX_STORE:-}"/* ]] && [ -L "$dir" ]; do
+            (( ++symlinkDepth > 40 )) && break
             if dir2=$(readlink "$dir"); then
-                dir="dir2"
+                # A relative link target is relative to the directory containing
+                # the link, not to our working directory.
+                case "$dir2" in
+                    /*) dir="$dir2" ;;
+                    *) dir="${dir%/*}/$dir2" ;;
+                esac
             else
                 break
             fi
             if dir2=$(realpath -s "$dir"); then
-                dir="dir2"
+                dir="$dir2"
             else
                 break
             fi
