From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigtool: move to an updated nix-community fork
Date: Sat, 19 Sep 2026 14:13:01 +0000
Message-ID: <564939.patch.83e65837c5cc@nixpkgs.nixlore.dev>
In-Reply-To: <564939@nixpkgs.nixlore.dev>
References: <564939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564939/commits/83e65837c5cc949d1bb6f07259e9374e57040300
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move sigtool source to nix-community/sigtool
Add support for options required by swift-build
Add support for nested bundle signing (used by lots of real software)
---
 .../si/sigtool/0001-fix-build-with-gcc.patch  | 24 -------------------
 .../darwin/by-name/si/sigtool/package.nix     | 18 +++++++-------
 2 files changed, 9 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/by-name/si/sigtool/0001-fix-build-with-gcc.patch

diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/0001-fix-build-with-gcc.patch b/pkgs/os-specific/darwin/by-name/si/sigtool/0001-fix-build-with-gcc.patch
deleted file mode 100644
index dfebbdfb566e..000000000000
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/0001-fix-build-with-gcc.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From b18ae56b1bee86808d40f89900f999e835a7e1e9 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Fri, 13 Feb 2026 19:05:02 -0500
-Subject: [PATCH] fix-build-with-gcc
-
----
- emit.h | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/emit.h b/emit.h
-index 340f314..a8a6d3b 100644
---- a/emit.h
-+++ b/emit.h
-@@ -6,6 +6,7 @@
- #include <memory>
- #include <arpa/inet.h>
- #include <cmath>
-+#include <cstdint>
- 
- namespace SigTool {
- 
--- 
-2.51.2
-
diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
index d565bd4fb8c8..6c12ad7d93a2 100644
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
@@ -4,26 +4,25 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  libplist,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sigtool";
-  version = "0.1.3";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
-    owner = "thefloweringash";
+    owner = "nix-community";
     repo = "sigtool";
     rev = "v${version}";
-    sha256 = "sha256-K3VSFaqcZEomF7kROJz+AwxdW1MmxxEFDaRnWnzcw54=";
+    sha256 = "sha256-czprDpXy+wflnzqIeCIqxwPewYIYv8xlKzRp6eEhcqw=";
   };
 
-  patches = [
-    # Fix missing `UINT64_C` when building with GCC on Linux
-    ./0001-fix-build-with-gcc.patch
-  ];
-
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libplist
+  ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
@@ -33,5 +32,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     mainProgram = "sigtool";
+    maintainers = [ lib.maintainers.viraptor ];
   };
 }
