From: "whispers" <dawnofmidnight@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasquatch: fix build for gcc 15
Date: Sun, 21 Dec 2025 06:26:02 +0000
Message-ID: <472892.patch.8ff4c75b73c5@nixpkgs.nixlore.dev>
In-Reply-To: <472892@nixpkgs.nixlore.dev>
References: <472892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472892/commits/8ff4c75b73c55c690535899eb86fe18cfac2fcf5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 defaults to C23, so the interpretation of a function with an
empty parameter list becomes that it has no parameters instead of
ambiguous. Thus, we include a patch to add missing parameters to
function definitions.
---
 .../sa/sasquatch/gcc15-fix-prototypes.patch   | 22 +++++++++++++++++++
 pkgs/by-name/sa/sasquatch/package.nix         |  7 +++++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/sa/sasquatch/gcc15-fix-prototypes.patch

diff --git a/pkgs/by-name/sa/sasquatch/gcc15-fix-prototypes.patch b/pkgs/by-name/sa/sasquatch/gcc15-fix-prototypes.patch
new file mode 100644
index 000000000000..062bb357fce5
--- /dev/null
+++ b/pkgs/by-name/sa/sasquatch/gcc15-fix-prototypes.patch
@@ -0,0 +1,22 @@
+diff --git a/squashfs-tools/unsquashfs.c b/squashfs-tools/unsquashfs.c
+index ed5096b32d..adb6a91c7e 100644
+--- a/squashfs-tools/unsquashfs.c
++++ b/squashfs-tools/unsquashfs.c
+@@ -146,7 +146,7 @@
+ 
+ #define MAX_LINE 16384
+ 
+-void sigwinch_handler()
++void sigwinch_handler(int _signal)
+ {
+ 	struct winsize winsize;
+ 
+@@ -160,7 +160,7 @@
+ }
+ 
+ 
+-void sigalrm_handler()
++void sigalrm_handler(int _signal)
+ {
+ 	rotate = (rotate + 1) % 4;
+ }
diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
index fba9da9c1dbb..fac1e79e72e3 100644
--- a/pkgs/by-name/sa/sasquatch/package.nix
+++ b/pkgs/by-name/sa/sasquatch/package.nix
@@ -23,7 +23,12 @@ let
       hash = "sha256-4Mltt0yFt4oh9hsrHL8/ch5n7nZYiXIJ1UgLktPvlKQ=";
     };
 
-    patches = lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
+    patches = [
+      # Fix build for GCC 15/C23 by adding parameters to unsquashfs signal
+      # handlers instead of relying on an empty parameter list.
+      ./gcc15-fix-prototypes.patch
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin.patch;
 
     strictDeps = true;
     nativeBuildInputs = [ which ];
