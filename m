From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: simplify unpackPhase existing dirs detection
Date: Wed, 16 Sep 2026 03:03:50 +0000
Message-ID: <563756.patch.9b5555228dc5@nixpkgs.nixlore.dev>
In-Reply-To: <563756@nixpkgs.nixlore.dev>
References: <563756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563756/commits/9b5555228dc550a65c50b86d7c33f762d9a8d789
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code collects existing dirs, unpacks, and then iterates over new
directories. The code mostly works but relies on non-obvious
implementation where the list of existing dirs is collected into a
single string where elements are separated by two space characters.

This is slightly unclear to a casual reader, plus it can fail in some
corner cases (e.g. when a newly unpacked directory has two space
characters in its name, or special characters like `*`).
---
 pkgs/stdenv/generic/setup.sh | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 98eeded49b8c..9daea9ca9fb4 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1318,10 +1318,11 @@ unpackPhase() {
     # source archives, we record the contents of the current
     # directory, then look below which directory got added.  Yeah,
     # it's rather hacky.
-    local dirsBefore=""
+    local -a dirsBefore=()
+    local dirBefore
     for i in *; do
         if [ -d "$i" ]; then
-            dirsBefore="$dirsBefore $i "
+            dirsBefore+=("$i")
         fi
     done
 
@@ -1340,17 +1341,17 @@ unpackPhase() {
     elif [ -z "$sourceRoot" ]; then
         for i in *; do
             if [ -d "$i" ]; then
-                case $dirsBefore in
-                    *\ $i\ *)
-                        ;;
-                    *)
-                        if [ -n "$sourceRoot" ]; then
-                            echo "unpacker produced multiple directories"
-                            exit 1
-                        fi
-                        sourceRoot="$i"
-                        ;;
-                esac
+                for dirBefore in "${dirsBefore[@]}"; do
+                    if [ "$i" = "$dirBefore" ]; then
+                        continue 2
+                    fi
+                done
+
+                if [ -n "$sourceRoot" ]; then
+                    echo "unpacker produced multiple directories"
+                    exit 1
+                fi
+                sourceRoot="$i"
             fi
         done
     fi
