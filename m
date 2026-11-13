From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hollywood: 1.22 -> 1.26
Date: Fri, 13 Nov 2026 20:48:54 +0000
Message-ID: <587838.patch.37700ab77f29@nixpkgs.nixlore.dev>
In-Reply-To: <587838@nixpkgs.nixlore.dev>
References: <587838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587838/commits/37700ab77f2979fe0db38e5133bf67a9aaa72157
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hollywood/nixos-paths.patch | 57 +++++++++++++--------
 pkgs/by-name/ho/hollywood/package.nix       | 16 ++++--
 2 files changed, 46 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ho/hollywood/nixos-paths.patch b/pkgs/by-name/ho/hollywood/nixos-paths.patch
index d280a6b003c1..df034e96586e 100644
--- a/pkgs/by-name/ho/hollywood/nixos-paths.patch
+++ b/pkgs/by-name/ho/hollywood/nixos-paths.patch
@@ -1,36 +1,49 @@
 diff --git a/bin/hollywood b/bin/hollywood
-index 6f1ee68..09bc4ea 100755
+index 8e5cc34..7dae73b 100755
 --- a/bin/hollywood
 +++ b/bin/hollywood
-@@ -74,7 +74,7 @@ if [ -z "$TMUX" ]; then
+@@ -89,7 +89,7 @@ if [ -z "$TMUX" ]; then
  	else
  		tmux_launcher=tmux
  	fi
--	$tmux_launcher new-session -d -s $PKG "/bin/bash"
+-	$tmux_launcher new-session -d -s $PKG "bash"
 +	$tmux_launcher new-session -d -s $PKG "/usr/bin/env bash"
- 	$tmux_launcher send-keys -t $PKG "$0 $1"
+ 	$tmux_launcher send-keys -t $PKG "$0 -s $SPLITS -d $DELAY"
  	$tmux_launcher send-keys -t $PKG Enter
  	exec $tmux_launcher attach-session -t $PKG
+diff --git a/lib/hollywood/bat b/lib/hollywood/bat
+index cc87965..f129455 100755
+--- a/lib/hollywood/bat
++++ b/lib/hollywood/bat
+@@ -18,7 +18,7 @@ command -v batcat >/dev/null 2>&1 || exit 1
+ 
+ trap "pkill -9 -f lib/hollywood/ >/dev/null 2>&1; exit" INT
+ while true; do
+-	f=$(find /usr -name "*.py" -o -name "*.js" -o -name "*.c" -o -name "*.h" -o -name "*.sh" -o -name "*.pl" -o -name "*.rb" 2>/dev/null | sort -R | head -n1)
++	f=$(find /usr /run/current-system/sw -name "*.py" -o -name "*.js" -o -name "*.c" -o -name "*.h" -o -name "*.sh" -o -name "*.pl" -o -name "*.rb" 2>/dev/null | sort -R | head -n1)
+ 	[ -z "$f" ] && exit 1
+ 	clear
+ 	batcat --color=always --style=full --paging=never "$f" 2>/dev/null
 diff --git a/lib/hollywood/code b/lib/hollywood/code
-index 532ce73..3448447 100755
+index f14c9d5..aa34717 100755
 --- a/lib/hollywood/code
 +++ b/lib/hollywood/code
-@@ -19,7 +19,7 @@ command -v view >/dev/null 2>&1 || exit 1
+@@ -21,7 +21,7 @@ command -v pygmentize >/dev/null 2>&1 && viewer="pygmentize" || viewer="cat"
  
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ trap "pkill -9 -f lib/hollywood/ >/dev/null 2>&1; exit" INT
  while true; do
--	FILES=$(locate -l 4096 "/usr/*.java" "/usr/*.c" "/usr/*.cpp" 2>/dev/null | sort -R)
-+	FILES=$(locate -l 4096 "/usr/*.java" "/run/current-system/sw/*.java" "/usr/*.c" "/run/current-system/sw/*.c" "/usr/*.cpp" "/run/current-system/sw/*.cpp" 2>/dev/null | sort -R)
+-	FILES=$(find /usr -readable -size +0 -type f \( -name \*.java -o -name \*.c -o -name \*.cpp -o -name \*.py \) 2>/dev/null | sort -R)
++	FILES=$(find /usr /run/current-system/sw -readable -size +0 -type f \( -name \*.java -o -name \*.c -o -name \*.cpp -o -name \*.py \) 2>/dev/null | sort -R)
  	for f in $FILES; do
- 		[ -r "$f" ] || continue
- 		[ -s "$f" ] || continue
+ 		$viewer "$f" 2>/dev/null || true
+ 		sleep 2
 diff --git a/lib/hollywood/hexdump b/lib/hollywood/hexdump
-index f2fb0bd..db059f5 100755
+index 954cc88..e812e6d 100755
 --- a/lib/hollywood/hexdump
 +++ b/lib/hollywood/hexdump
 @@ -19,8 +19,8 @@ command -v ccze >/dev/null 2>&1 || exit 1
  
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ trap "pkill -9 -f lib/hollywood/ >/dev/null 2>&1; exit" INT
  while true; do
 -	for f in $(ls /usr/bin/ | sort -R); do
 -		head -c 4096 "/usr/bin/$f" | hexdump -C | ccze -A -c default=green -c dir="bold green"
@@ -40,25 +53,25 @@ index f2fb0bd..db059f5 100755
  	done
  done
 diff --git a/lib/hollywood/jp2a b/lib/hollywood/jp2a
-index e87b950..6541f80 100755
+index 27dc4f4..ef1274c 100755
 --- a/lib/hollywood/jp2a
 +++ b/lib/hollywood/jp2a
-@@ -19,7 +19,7 @@ command -v jp2a >/dev/null 2>&1 || exit 1
+@@ -22,7 +22,7 @@ command -v jp2a >/dev/null 2>&1 || exit 1
  
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ trap "pkill -9 -f lib/hollywood/ >/dev/null 2>&1; exit" INT
  while true; do
--	FILES=$(locate -l 4096 "/usr/*jpg" 2>/dev/null | sort -R)
-+	FILES=$(locate -l 4096 "/usr/*jpg" "/run/current-system/sw/*jpg" 2>/dev/null | sort -R)
+-	FILES=$(find /usr -readable -size +0 -type f -name \*.jpg 2>/dev/null | sort -R)
++	FILES=$(find /usr /run/current-system/sw -readable -size +0 -type f -name \*.jpg 2>/dev/null | sort -R)
  	for f in $FILES; do
- 		[ -r "$f" ] || continue
- 		[ -s "$f" ] || continue
+ 		clear
+ 		jp2a --colors --term-fit "$f"
 diff --git a/lib/hollywood/man b/lib/hollywood/man
-index 2d42513..f4d8bbb 100755
+index d8a1345..50f425f 100755
 --- a/lib/hollywood/man
 +++ b/lib/hollywood/man
 @@ -19,7 +19,7 @@ command -v ccze >/dev/null 2>&1 || exit 1
  
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ trap "pkill -9 -f lib/hollywood/ >/dev/null 2>&1; exit" INT
  while true; do
 -	FILES=$(ls /usr/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
 +	FILES=$(ls /usr/share/man/man1/ /run/current-system/sw/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
diff --git a/pkgs/by-name/ho/hollywood/package.nix b/pkgs/by-name/ho/hollywood/package.nix
index 89224b37a629..27d933f4d9e7 100644
--- a/pkgs/by-name/ho/hollywood/package.nix
+++ b/pkgs/by-name/ho/hollywood/package.nix
@@ -21,17 +21,20 @@
   ccze,
   ncurses,
   tmux,
+  pv,
+  bat,
+  figlet,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hollywood";
-  version = "1.22";
+  version = "1.26";
 
   src = fetchFromGitHub {
     owner = "dustinkirkland";
     repo = "hollywood";
-    rev = "35275a68c37bbc39d8b2b0e4664a0c2f5451e5f6";
-    sha256 = "sha256-faIm1uXERvIDZ6SK6uarVkWGNJskAroHgq5Cg7nUZc4=";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-8e+XyMZ9xPkMKYt+vgmdPJZqjQDj0yfVmycbdHl6BrA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -66,6 +69,9 @@ stdenv.mkDerivation {
         tree
         findutils
         ccze
+        pv
+        bat
+        figlet
       ];
     in
     ''
@@ -87,4 +93,4 @@ stdenv.mkDerivation {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ olduser101 ];
   };
-}
+})
