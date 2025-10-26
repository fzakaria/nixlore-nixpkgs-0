From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmidi: 2.0.6 -> 2.0.7
Date: Sun, 26 Oct 2025 15:24:05 +0000
Message-ID: <455906.patch.8cd51bd98a33@nixpkgs.nixlore.dev>
In-Reply-To: <455906@nixpkgs.nixlore.dev>
References: <455906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455906/commits/8cd51bd98a331abad04ec442390107116af8d873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/PortMidi/portmidi/releases/tag/v2.0.7
---
 pkgs/by-name/po/portmidi/missing-header.diff | 12 ------------
 pkgs/by-name/po/portmidi/package.nix         |  9 ++-------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/po/portmidi/missing-header.diff

diff --git a/pkgs/by-name/po/portmidi/missing-header.diff b/pkgs/by-name/po/portmidi/missing-header.diff
deleted file mode 100644
index 1fa1f147014e..000000000000
--- a/pkgs/by-name/po/portmidi/missing-header.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/porttime/ptmacosx_mach.c b/porttime/ptmacosx_mach.c
-index 10c3554..712a974 100755
---- a/porttime/ptmacosx_mach.c
-+++ b/porttime/ptmacosx_mach.c
-@@ -12,6 +12,7 @@
- 
- #include "porttime.h"
- #include "sys/time.h"
-+#include "sys/qos.h"
- #include "pthread.h"
- 
- #ifndef NSEC_PER_MSEC
diff --git a/pkgs/by-name/po/portmidi/package.nix b/pkgs/by-name/po/portmidi/package.nix
index 67fdecd0f655..89806fc8ff0f 100644
--- a/pkgs/by-name/po/portmidi/package.nix
+++ b/pkgs/by-name/po/portmidi/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "portmidi";
-  version = "2.0.6";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "portmidi";
     repo = "portmidi";
     rev = "v${version}";
-    sha256 = "sha256-ou+zN4XnR+QaWC/hzgtThVbeZ/3UVLTpZ9O+eQSGVBs=";
+    sha256 = "sha256-kmyjOsjLG56Qqrf6DqgOTpt4A4aCMvCI3koiUoKzwrE=";
   };
 
   cmakeFlags = [
@@ -24,11 +24,6 @@ stdenv.mkDerivation rec {
     "-DCMAKE_RUNTIME_OUTPUT_DIRECTORY=Release"
   ];
 
-  patches = [
-    # Add missing header include
-    ./missing-header.diff
-  ];
-
   postInstall =
     let
       ext = stdenv.hostPlatform.extensions.sharedLibrary;
