From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] zxing: add zxing-gui-runner
Date: Sun, 21 Dec 2025 10:05:16 +0000
Message-ID: <472926.patch.77ac9c6301cc@nixpkgs.nixlore.dev>
In-Reply-To: <472926@nixpkgs.nixlore.dev>
References: <472926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472926/commits/77ac9c6301ccf45befc77117a14668e0024900a9
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing/package.nix         | 11 ++++++-----
 pkgs/by-name/zx/zxing/zxing-gui-runner.sh |  3 +++
 pkgs/by-name/zx/zxing/zxing.sh            |  3 +++
 3 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/zx/zxing/zxing-gui-runner.sh

diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index 23f75a5ca693..3e961e814dc3 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -29,11 +29,12 @@ maven.buildMavenPackage rec {
 
     mkdir -p "$out/lib/java" "$out/bin"
     cp "target/javase-${version}-jar-with-dependencies.jar" "$out/lib/java"
-    substituteAll "${./java-zxing.sh}" "$out/bin/java-zxing"
-    substituteAll "${./zxing-cmdline-runner.sh}" "$out/bin/zxing-cmdline-runner"
-    substituteAll "${./zxing-cmdline-encoder.sh}" "$out/bin/zxing-cmdline-encoder"
-    substituteAll "${./zxing.sh}" "$out/bin/zxing"
-    chmod a+x "$out/bin"/*
+    for source in "${./java-zxing.sh}" "${./zxing-cmdline-encoder.sh}" "${./zxing-cmdline-runner.sh}" "${./zxing-gui-runner.sh}" "${./zxing.sh}"; do
+        target="''${source#*-}"
+        target="$out/bin/''${target%.sh}"
+        substituteAll "$source" "$target"
+        chmod a+x "$target"
+    done
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/zx/zxing/zxing-gui-runner.sh b/pkgs/by-name/zx/zxing/zxing-gui-runner.sh
new file mode 100644
index 000000000000..69b81b5f8991
--- /dev/null
+++ b/pkgs/by-name/zx/zxing/zxing-gui-runner.sh
@@ -0,0 +1,3 @@
+#! /bin/sh
+
+@out@/bin/java-zxing com.google.zxing.client.j2se.GUIRunner "$@"
diff --git a/pkgs/by-name/zx/zxing/zxing.sh b/pkgs/by-name/zx/zxing/zxing.sh
index 7c81c50aa451..f5891cfdd874 100644
--- a/pkgs/by-name/zx/zxing/zxing.sh
+++ b/pkgs/by-name/zx/zxing/zxing.sh
@@ -8,6 +8,9 @@ case "$choice" in
     decode | read | run | CommandLineRunner)
         @out@/bin/zxing-cmdline-runner "$@";
         ;;
+    gui | GUIRunner)
+        @out@/bin/zxing-gui-runner "$@";
+        ;;
     help | usage | --help | --usage | -h)
         @out@/bin/zxing read --help;
         @out@/bin/zxing write --help;
