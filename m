From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] ninja: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:43 +0000
Message-ID: <447520.patch.2ebfacb0ed43@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/2ebfacb0ed4382d6ece7ddbbcd19a6171b13b820
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ninja/fix-cygwin-build.patch | 12 ++++++++++++
 pkgs/by-name/ni/ninja/package.nix            |  7 ++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ni/ninja/fix-cygwin-build.patch

diff --git a/pkgs/by-name/ni/ninja/fix-cygwin-build.patch b/pkgs/by-name/ni/ninja/fix-cygwin-build.patch
new file mode 100644
index 000000000000..04211bcf0094
--- /dev/null
+++ b/pkgs/by-name/ni/ninja/fix-cygwin-build.patch
@@ -0,0 +1,12 @@
+diff --git a/src/util.cc b/src/util.cc
+index aeb1ce4..876cc3d 100644
+--- a/src/util.cc
++++ b/src/util.cc
+@@ -17,6 +17,7 @@
+ #ifdef __CYGWIN__
+ #include <windows.h>
+ #include <io.h>
++#include <sched.h>
+ #elif defined( _WIN32)
+ #include <windows.h>
+ #include <io.h>
diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index 6f15be615ace..2625feb1f433 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isCygwin {
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isCygwin "-D_POSIX_C_SOURCE=200809L -D_GNU_SOURCE";
+  };
+
   nativeBuildInputs = [
     python3
     re2c
@@ -62,7 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ninja-build/ninja/commit/9cf13cd1ecb7ae649394f4133d121a01e191560b.patch";
       hash = "sha256-zlMs9LDJ2thtiSUjbsONyqoyYxrB/Ilt2Ljr0nCU6nQ=";
     })
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   postPatch = ''
     # write rebuild args to file after bootstrap
