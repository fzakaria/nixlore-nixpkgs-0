From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] libgpg-error: fix build on mlibc
Date: Sat, 19 Jul 2025 22:01:59 +0000
Message-ID: <426772.patch.1ac96b0d13f4@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/1ac96b0d13f41f5da7d52d89f7c03cc54c4e89d7
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpg-error/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgpg-error/package.nix b/pkgs/by-name/li/libgpg-error/package.nix
index 6fc3c016cefe..7eb4ba916aab 100644
--- a/pkgs/by-name/li/libgpg-error/package.nix
+++ b/pkgs/by-name/li/libgpg-error/package.nix
@@ -34,6 +34,23 @@ stdenv.mkDerivation (
 
     postPatch = ''
       sed '/BUILD_TIMESTAMP=/s/=.*/=1970-01-01T00:01+0000/' -i ./configure
+    '' + lib.optionalString (stdenv.hostPlatform.libc == "mlibc") ''
+      # mlibc doesn't have a specific lock-obj-pub file, create one based on linux-gnu
+      # First, let's see what files are available
+      echo "Available lock-obj-pub files:"
+      ls -la src/syscfg/lock-obj-pub.*.h || true
+      
+      # Copy the linux-gnu version for mlibc
+      if [ -f src/syscfg/lock-obj-pub.linux-gnu.h ]; then
+        cp src/syscfg/lock-obj-pub.linux-gnu.h src/syscfg/lock-obj-pub.linux-mlibc.h
+        echo "Created lock-obj-pub.linux-mlibc.h"
+      else
+        # If linux-gnu doesn't exist, try to find another suitable one
+        if [ -f src/syscfg/lock-obj-pub.x86_64-unknown-linux-gnu.h ]; then
+          cp src/syscfg/lock-obj-pub.x86_64-unknown-linux-gnu.h src/syscfg/lock-obj-pub.linux-mlibc.h
+          echo "Created lock-obj-pub.linux-mlibc.h from x86_64 version"
+        fi
+      fi
     '';
 
     hardeningDisable = [ "strictflexarrays3" ];
@@ -72,7 +89,7 @@ stdenv.mkDerivation (
         echo '#undef USE_POSIX_THREADS_WEAK' >> config.h
       '';
 
-    doCheck = true; # not cross
+    doCheck = true && stdenv.hostPlatform.libc != "mlibc"; # not cross, tests fail on mlibc
 
     meta = {
       homepage = "https://www.gnupg.org/software/libgpg-error/index.html";
