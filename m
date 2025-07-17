From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hollywood: migrate to by-name
Date: Thu, 17 Jul 2025 22:00:15 +0000
Message-ID: <426218.patch.7914096306b6@nixpkgs.nixlore.dev>
In-Reply-To: <426218@nixpkgs.nixlore.dev>
References: <426218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426218/commits/7914096306b6c4f20ef71b0f23eafb181f4a005a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hollywood/default.nix  | 90 -------------------
 .../misc/hollywood/nixos-paths.patch          | 67 --------------
 pkgs/by-name/ho/hollywood/nixos-paths.patch   | 67 ++++++++++++++
 pkgs/by-name/ho/hollywood/package.nix         | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 157 insertions(+), 161 deletions(-)
 delete mode 100644 pkgs/applications/misc/hollywood/default.nix
 delete mode 100644 pkgs/applications/misc/hollywood/nixos-paths.patch
 create mode 100644 pkgs/by-name/ho/hollywood/nixos-paths.patch
 create mode 100644 pkgs/by-name/ho/hollywood/package.nix

diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
deleted file mode 100644
index 3761121dabd3..000000000000
--- a/pkgs/applications/misc/hollywood/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  lib,
-  coreutils,
-  apg,
-  atop,
-  bmon,
-  cmatrix,
-  pygments,
-  moreutils,
-  util-linux,
-  jp2a,
-  man,
-  mplayer,
-  openssh,
-  tree,
-  mlocate,
-  findutils,
-  ccze,
-  ncurses,
-  tmux,
-}:
-
-stdenv.mkDerivation {
-  pname = "hollywood";
-  version = "1.22";
-
-  src = fetchFromGitHub {
-    owner = "dustinkirkland";
-    repo = "hollywood";
-    rev = "35275a68c37bbc39d8b2b0e4664a0c2f5451e5f6";
-    sha256 = "sha256-faIm1uXERvIDZ6SK6uarVkWGNJskAroHgq5Cg7nUZc4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  patches = [ ./nixos-paths.patch ];
-  postPatch = ''
-    rm lib/hollywood/speedometer
-    rm bin/wallstreet
-    rm -r lib/wallstreet
-  '';
-
-  dontBuild = true;
-
-  installPhase =
-    let
-      pathDeps = [
-        tmux
-        coreutils
-        ncurses
-        jp2a
-        mlocate
-        apg
-        atop
-        bmon
-        cmatrix
-        pygments
-        moreutils
-        util-linux
-        man
-        mplayer
-        openssh
-        tree
-        findutils
-        ccze
-      ];
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out
-      cp -r bin $out/bin
-      cp -r lib $out/lib
-      cp -r share $out/share
-      wrapProgram $out/bin/hollywood --prefix PATH : ${lib.makeBinPath pathDeps}
-
-      runHook postInstall
-    '';
-
-  meta = {
-    description = "Fill your console with Hollywood melodrama technobabble";
-    mainProgram = "hollywood";
-    homepage = "https://a.hollywood.computer/";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/misc/hollywood/nixos-paths.patch b/pkgs/applications/misc/hollywood/nixos-paths.patch
deleted file mode 100644
index d280a6b003c1..000000000000
--- a/pkgs/applications/misc/hollywood/nixos-paths.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff --git a/bin/hollywood b/bin/hollywood
-index 6f1ee68..09bc4ea 100755
---- a/bin/hollywood
-+++ b/bin/hollywood
-@@ -74,7 +74,7 @@ if [ -z "$TMUX" ]; then
- 	else
- 		tmux_launcher=tmux
- 	fi
--	$tmux_launcher new-session -d -s $PKG "/bin/bash"
-+	$tmux_launcher new-session -d -s $PKG "/usr/bin/env bash"
- 	$tmux_launcher send-keys -t $PKG "$0 $1"
- 	$tmux_launcher send-keys -t $PKG Enter
- 	exec $tmux_launcher attach-session -t $PKG
-diff --git a/lib/hollywood/code b/lib/hollywood/code
-index 532ce73..3448447 100755
---- a/lib/hollywood/code
-+++ b/lib/hollywood/code
-@@ -19,7 +19,7 @@ command -v view >/dev/null 2>&1 || exit 1
- 
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
- while true; do
--	FILES=$(locate -l 4096 "/usr/*.java" "/usr/*.c" "/usr/*.cpp" 2>/dev/null | sort -R)
-+	FILES=$(locate -l 4096 "/usr/*.java" "/run/current-system/sw/*.java" "/usr/*.c" "/run/current-system/sw/*.c" "/usr/*.cpp" "/run/current-system/sw/*.cpp" 2>/dev/null | sort -R)
- 	for f in $FILES; do
- 		[ -r "$f" ] || continue
- 		[ -s "$f" ] || continue
-diff --git a/lib/hollywood/hexdump b/lib/hollywood/hexdump
-index f2fb0bd..db059f5 100755
---- a/lib/hollywood/hexdump
-+++ b/lib/hollywood/hexdump
-@@ -19,8 +19,8 @@ command -v ccze >/dev/null 2>&1 || exit 1
- 
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
- while true; do
--	for f in $(ls /usr/bin/ | sort -R); do
--		head -c 4096 "/usr/bin/$f" | hexdump -C | ccze -A -c default=green -c dir="bold green"
-+	for f in $(find /usr/bin/ /run/current-system/sw/bin/ | sort -R); do
-+		head -c 4096 "$f" | hexdump -C | ccze -A -c default=green -c dir="bold green"
- 		sleep 0.7
- 	done
- done
-diff --git a/lib/hollywood/jp2a b/lib/hollywood/jp2a
-index e87b950..6541f80 100755
---- a/lib/hollywood/jp2a
-+++ b/lib/hollywood/jp2a
-@@ -19,7 +19,7 @@ command -v jp2a >/dev/null 2>&1 || exit 1
- 
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
- while true; do
--	FILES=$(locate -l 4096 "/usr/*jpg" 2>/dev/null | sort -R)
-+	FILES=$(locate -l 4096 "/usr/*jpg" "/run/current-system/sw/*jpg" 2>/dev/null | sort -R)
- 	for f in $FILES; do
- 		[ -r "$f" ] || continue
- 		[ -s "$f" ] || continue
-diff --git a/lib/hollywood/man b/lib/hollywood/man
-index 2d42513..f4d8bbb 100755
---- a/lib/hollywood/man
-+++ b/lib/hollywood/man
-@@ -19,7 +19,7 @@ command -v ccze >/dev/null 2>&1 || exit 1
- 
- trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
- while true; do
--	FILES=$(ls /usr/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
-+	FILES=$(ls /usr/share/man/man1/ /run/current-system/sw/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
- 	for f in $FILES; do
- 		man "$f" | ccze -A
- 		sleep 0.2
diff --git a/pkgs/by-name/ho/hollywood/nixos-paths.patch b/pkgs/by-name/ho/hollywood/nixos-paths.patch
new file mode 100644
index 000000000000..d280a6b003c1
--- /dev/null
+++ b/pkgs/by-name/ho/hollywood/nixos-paths.patch
@@ -0,0 +1,67 @@
+diff --git a/bin/hollywood b/bin/hollywood
+index 6f1ee68..09bc4ea 100755
+--- a/bin/hollywood
++++ b/bin/hollywood
+@@ -74,7 +74,7 @@ if [ -z "$TMUX" ]; then
+ 	else
+ 		tmux_launcher=tmux
+ 	fi
+-	$tmux_launcher new-session -d -s $PKG "/bin/bash"
++	$tmux_launcher new-session -d -s $PKG "/usr/bin/env bash"
+ 	$tmux_launcher send-keys -t $PKG "$0 $1"
+ 	$tmux_launcher send-keys -t $PKG Enter
+ 	exec $tmux_launcher attach-session -t $PKG
+diff --git a/lib/hollywood/code b/lib/hollywood/code
+index 532ce73..3448447 100755
+--- a/lib/hollywood/code
++++ b/lib/hollywood/code
+@@ -19,7 +19,7 @@ command -v view >/dev/null 2>&1 || exit 1
+ 
+ trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ while true; do
+-	FILES=$(locate -l 4096 "/usr/*.java" "/usr/*.c" "/usr/*.cpp" 2>/dev/null | sort -R)
++	FILES=$(locate -l 4096 "/usr/*.java" "/run/current-system/sw/*.java" "/usr/*.c" "/run/current-system/sw/*.c" "/usr/*.cpp" "/run/current-system/sw/*.cpp" 2>/dev/null | sort -R)
+ 	for f in $FILES; do
+ 		[ -r "$f" ] || continue
+ 		[ -s "$f" ] || continue
+diff --git a/lib/hollywood/hexdump b/lib/hollywood/hexdump
+index f2fb0bd..db059f5 100755
+--- a/lib/hollywood/hexdump
++++ b/lib/hollywood/hexdump
+@@ -19,8 +19,8 @@ command -v ccze >/dev/null 2>&1 || exit 1
+ 
+ trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ while true; do
+-	for f in $(ls /usr/bin/ | sort -R); do
+-		head -c 4096 "/usr/bin/$f" | hexdump -C | ccze -A -c default=green -c dir="bold green"
++	for f in $(find /usr/bin/ /run/current-system/sw/bin/ | sort -R); do
++		head -c 4096 "$f" | hexdump -C | ccze -A -c default=green -c dir="bold green"
+ 		sleep 0.7
+ 	done
+ done
+diff --git a/lib/hollywood/jp2a b/lib/hollywood/jp2a
+index e87b950..6541f80 100755
+--- a/lib/hollywood/jp2a
++++ b/lib/hollywood/jp2a
+@@ -19,7 +19,7 @@ command -v jp2a >/dev/null 2>&1 || exit 1
+ 
+ trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ while true; do
+-	FILES=$(locate -l 4096 "/usr/*jpg" 2>/dev/null | sort -R)
++	FILES=$(locate -l 4096 "/usr/*jpg" "/run/current-system/sw/*jpg" 2>/dev/null | sort -R)
+ 	for f in $FILES; do
+ 		[ -r "$f" ] || continue
+ 		[ -s "$f" ] || continue
+diff --git a/lib/hollywood/man b/lib/hollywood/man
+index 2d42513..f4d8bbb 100755
+--- a/lib/hollywood/man
++++ b/lib/hollywood/man
+@@ -19,7 +19,7 @@ command -v ccze >/dev/null 2>&1 || exit 1
+ 
+ trap "pkill -f -9 lib/hollywood/ >/dev/null 2>&1; exit" INT
+ while true; do
+-	FILES=$(ls /usr/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
++	FILES=$(ls /usr/share/man/man1/ /run/current-system/sw/share/man/man1/ | sort -R | sed "s/\.1\.gz.*$//" | head -n 4096)
+ 	for f in $FILES; do
+ 		man "$f" | ccze -A
+ 		sleep 0.2
diff --git a/pkgs/by-name/ho/hollywood/package.nix b/pkgs/by-name/ho/hollywood/package.nix
new file mode 100644
index 000000000000..3761121dabd3
--- /dev/null
+++ b/pkgs/by-name/ho/hollywood/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  lib,
+  coreutils,
+  apg,
+  atop,
+  bmon,
+  cmatrix,
+  pygments,
+  moreutils,
+  util-linux,
+  jp2a,
+  man,
+  mplayer,
+  openssh,
+  tree,
+  mlocate,
+  findutils,
+  ccze,
+  ncurses,
+  tmux,
+}:
+
+stdenv.mkDerivation {
+  pname = "hollywood";
+  version = "1.22";
+
+  src = fetchFromGitHub {
+    owner = "dustinkirkland";
+    repo = "hollywood";
+    rev = "35275a68c37bbc39d8b2b0e4664a0c2f5451e5f6";
+    sha256 = "sha256-faIm1uXERvIDZ6SK6uarVkWGNJskAroHgq5Cg7nUZc4=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  patches = [ ./nixos-paths.patch ];
+  postPatch = ''
+    rm lib/hollywood/speedometer
+    rm bin/wallstreet
+    rm -r lib/wallstreet
+  '';
+
+  dontBuild = true;
+
+  installPhase =
+    let
+      pathDeps = [
+        tmux
+        coreutils
+        ncurses
+        jp2a
+        mlocate
+        apg
+        atop
+        bmon
+        cmatrix
+        pygments
+        moreutils
+        util-linux
+        man
+        mplayer
+        openssh
+        tree
+        findutils
+        ccze
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r bin $out/bin
+      cp -r lib $out/lib
+      cp -r share $out/share
+      wrapProgram $out/bin/hollywood --prefix PATH : ${lib.makeBinPath pathDeps}
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Fill your console with Hollywood melodrama technobabble";
+    mainProgram = "hollywood";
+    homepage = "https://a.hollywood.computer/";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8df040634ca..65d3b6d5be7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12508,10 +12508,6 @@ with pkgs;
       haskellPackages.hledger-web;
   hledger-utils = with python3.pkgs; toPythonApplication hledger-utils;
 
-  hollywood = callPackage ../applications/misc/hollywood {
-    inherit (python3Packages) pygments;
-  };
-
   hovercraft = python3Packages.callPackage ../applications/misc/hovercraft { };
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
