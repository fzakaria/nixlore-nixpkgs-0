From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: ignore symlinks during unpack
Date: Wed, 16 Sep 2026 02:40:19 +0000
Message-ID: <563752.patch.51eae688286e@nixpkgs.nixlore.dev>
In-Reply-To: <563752@nixpkgs.nixlore.dev>
References: <563752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563752/commits/51eae688286e446907df1c5f43a06a3e1d5a9197
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the unpacked archive contains a symlink, and it points to a real
directory (which in case of disabled sandbox can be outside of nix
store), the package may choose it for its sourceRoot.

I don't see a reason for symlinks to ever be sourceRoots, so let's just
ignore them and only consider real directories.

Multiple undmg packages had to work around this behavior before:

https://github.com/NixOS/nixpkgs/pull/103651
https://github.com/NixOS/nixpkgs/pull/430640
https://github.com/NixOS/nixpkgs/pull/563748

(there are more...)

With this patch, we will be able to clean these workarounds up.
---
 pkgs/stdenv/generic/setup.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index eed3f63d6144..20c02bee1608 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1320,7 +1320,7 @@ unpackPhase() {
     local -a dirsBefore=()
     local dirBefore
     for i in *; do
-        if [ -d "$i" ]; then
+        if [ -d "$i" ] && [ ! -L "$i" ]; then
             dirsBefore+=("$i")
         fi
     done
@@ -1339,7 +1339,7 @@ unpackPhase() {
         runOneHook setSourceRoot
     elif [ -z "$sourceRoot" ]; then
         for i in *; do
-            if [ -d "$i" ]; then
+            if [ -d "$i" ] && [ ! -L "$i" ]; then
                 for dirBefore in "${dirsBefore[@]}"; do
                     if [ "$i" = "$dirBefore" ]; then
                         continue 2
