From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] zxing: correctly reference scripts with absolute paths
Date: Sun, 21 Dec 2025 10:05:13 +0000
Message-ID: <472926.patch.90a39aefb719@nixpkgs.nixlore.dev>
In-Reply-To: <472926@nixpkgs.nixlore.dev>
References: <472926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472926/commits/90a39aefb7198a8a0d622f7d7df14d4b2f500504
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for zxing to work properly when it is not in PATH, such as when using nix run,
and ensures that the correct version is used.
---
 pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh |  2 +-
 pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh  |  2 +-
 pkgs/by-name/zx/zxing/zxing.sh                 | 10 +++++-----
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh b/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
index a17ba49cecf0..29795971029b 100644
--- a/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
+++ b/pkgs/by-name/zx/zxing/zxing-cmdline-encoder.sh
@@ -1,3 +1,3 @@
 #! /bin/sh
 
-java-zxing com.google.zxing.client.j2se.CommandLineEncoder "$@"
+@out@/bin/java-zxing com.google.zxing.client.j2se.CommandLineEncoder "$@"
diff --git a/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh b/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
index cb2a25dc03f7..f2ec839e69c1 100644
--- a/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
+++ b/pkgs/by-name/zx/zxing/zxing-cmdline-runner.sh
@@ -1,3 +1,3 @@
 #! /bin/sh
 
-java-zxing com.google.zxing.client.j2se.CommandLineRunner "$@"
+@out@/bin/java-zxing com.google.zxing.client.j2se.CommandLineRunner "$@"
diff --git a/pkgs/by-name/zx/zxing/zxing.sh b/pkgs/by-name/zx/zxing/zxing.sh
index 40a416946aa0..dbc2083c0658 100644
--- a/pkgs/by-name/zx/zxing/zxing.sh
+++ b/pkgs/by-name/zx/zxing/zxing.sh
@@ -3,16 +3,16 @@ choice="$1";
 shift
 case "$choice" in
     encode | create | write | CommandLineEncoder)
-        zxing-cmdline-encoder "$@";
+        @out@/bin/zxing-cmdline-encoder "$@";
         ;;
     decode | read | run | CommandLineRunner)
-        zxing-cmdline-runner "$@";
+        @out@/bin/zxing-cmdline-runner "$@";
         ;;
     help | usage | --help | --usage | -h)
-        zxing read --help;
-        zxing write --help;
+        @out@/bin/zxing read --help;
+        @out@/bin/zxing write --help;
         ;;
     *)
-        zxing read "$choice" "$@"
+        @out@/bin/zxing read "$choice" "$@";
         ;;
 esac
