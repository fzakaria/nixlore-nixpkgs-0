From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang-analyzer: migrate to by-name
Date: Tue, 03 Mar 2026 01:00:36 +0000
Message-ID: <496044.patch.85a9442f582d@nixpkgs.nixlore.dev>
In-Reply-To: <496044@nixpkgs.nixlore.dev>
References: <496044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496044/commits/85a9442f582dc3e590f407f7d01206b2eef85c19
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...scan-build-to-use-NIX_CFLAGS_COMPILE.patch | 35 +++++++++++++
 pkgs/by-name/cl/clang-analyzer/package.nix    | 51 +++++++++++++++++++
 ...scan-build-to-use-NIX_CFLAGS_COMPILE.patch | 35 -------------
 .../tools/analysis/clang-analyzer/default.nix | 51 -------------------
 pkgs/top-level/all-packages.nix               |  5 --
 5 files changed, 86 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/cl/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
 create mode 100644 pkgs/by-name/cl/clang-analyzer/package.nix
 delete mode 100644 pkgs/development/tools/analysis/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
 delete mode 100644 pkgs/development/tools/analysis/clang-analyzer/default.nix

diff --git a/pkgs/by-name/cl/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch b/pkgs/by-name/cl/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
new file mode 100644
index 000000000000..87d79a070cd0
--- /dev/null
+++ b/pkgs/by-name/cl/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
@@ -0,0 +1,35 @@
+From 99a7e55a60c8d96e160f9104a3dd31b7914d3488 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Fri, 31 Jul 2020 09:22:03 +0100
+Subject: [PATCH] Fix scan-build to use NIX_CFLAGS_COMPILE
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ clang/tools/scan-build/libexec/ccc-analyzer | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/clang/tools/scan-build/libexec/ccc-analyzer
+b/clang/tools/scan-build/libexec/ccc-analyzer
+index ed0d4d3d73f3..2d5113435ca5 100755
+--- a/clang/tools/scan-build/libexec/ccc-analyzer
++++ b/clang/tools/scan-build/libexec/ccc-analyzer
+@@ -249,6 +249,14 @@ sub Analyze {
+       push @Args, "-target", $AnalyzerTarget;
+     }
+ 
++    # Add Nix flags to analysis
++    if (defined $ENV{'NIX_CFLAGS_COMPILE'}) {
++      my @nixArgs = split(/\s+/, $ENV{'NIX_CFLAGS_COMPILE'});
++      foreach my $nixArg (@nixArgs) {
++        push @Args, $nixArg;
++      }
++    }
++
+     my $AnalysisArgs = GetCCArgs($HtmlDir, "--analyze", \@Args);
+     @CmdArgs = @$AnalysisArgs;
+   }
+-- 
+2.33.0
diff --git a/pkgs/by-name/cl/clang-analyzer/package.nix b/pkgs/by-name/cl/clang-analyzer/package.nix
new file mode 100644
index 000000000000..81eb580b5569
--- /dev/null
+++ b/pkgs/by-name/cl/clang-analyzer/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  clang,
+  llvmPackages,
+  perl,
+  makeWrapper,
+  python3,
+}:
+
+stdenv.mkDerivation {
+  pname = "clang-analyzer";
+  inherit (llvmPackages.clang-unwrapped) src version;
+
+  patches = [ ./0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch ];
+  buildInputs = [
+    clang
+    llvmPackages.clang
+    perl
+    python3
+  ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/scan-view $out/bin
+    cp -R clang/tools/scan-view/share/* $out/share/scan-view
+    cp -R clang/tools/scan-view/bin/* $out/bin/scan-view
+    cp -R clang/tools/scan-build/* $out
+
+    rm $out/bin/*.bat $out/libexec/*.bat $out/CMakeLists.txt
+
+    wrapProgram $out/bin/scan-build \
+      --add-flags "--use-cc=${clang}/bin/clang" \
+      --add-flags "--use-c++=${clang}/bin/clang++" \
+      --add-flags "--use-analyzer='${llvmPackages.clang}/bin/clang'"
+  '';
+
+  meta = {
+    description = "Clang Static Analyzer";
+    longDescription = ''
+      The Clang Static Analyzer is a source code analysis tool that finds bugs
+      in C, C++, and Objective-C programs.
+    '';
+    homepage = "https://clang-analyzer.llvm.org/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch b/pkgs/development/tools/analysis/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
deleted file mode 100644
index 87d79a070cd0..000000000000
--- a/pkgs/development/tools/analysis/clang-analyzer/0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 99a7e55a60c8d96e160f9104a3dd31b7914d3488 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Fri, 31 Jul 2020 09:22:03 +0100
-Subject: [PATCH] Fix scan-build to use NIX_CFLAGS_COMPILE
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
----
- clang/tools/scan-build/libexec/ccc-analyzer | 8 ++++++++
- 1 file changed, 8 insertions(+)
-
-diff --git a/clang/tools/scan-build/libexec/ccc-analyzer
-b/clang/tools/scan-build/libexec/ccc-analyzer
-index ed0d4d3d73f3..2d5113435ca5 100755
---- a/clang/tools/scan-build/libexec/ccc-analyzer
-+++ b/clang/tools/scan-build/libexec/ccc-analyzer
-@@ -249,6 +249,14 @@ sub Analyze {
-       push @Args, "-target", $AnalyzerTarget;
-     }
- 
-+    # Add Nix flags to analysis
-+    if (defined $ENV{'NIX_CFLAGS_COMPILE'}) {
-+      my @nixArgs = split(/\s+/, $ENV{'NIX_CFLAGS_COMPILE'});
-+      foreach my $nixArg (@nixArgs) {
-+        push @Args, $nixArg;
-+      }
-+    }
-+
-     my $AnalysisArgs = GetCCArgs($HtmlDir, "--analyze", \@Args);
-     @CmdArgs = @$AnalysisArgs;
-   }
--- 
-2.33.0
diff --git a/pkgs/development/tools/analysis/clang-analyzer/default.nix b/pkgs/development/tools/analysis/clang-analyzer/default.nix
deleted file mode 100644
index 81eb580b5569..000000000000
--- a/pkgs/development/tools/analysis/clang-analyzer/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  clang,
-  llvmPackages,
-  perl,
-  makeWrapper,
-  python3,
-}:
-
-stdenv.mkDerivation {
-  pname = "clang-analyzer";
-  inherit (llvmPackages.clang-unwrapped) src version;
-
-  patches = [ ./0001-Fix-scan-build-to-use-NIX_CFLAGS_COMPILE.patch ];
-  buildInputs = [
-    clang
-    llvmPackages.clang
-    perl
-    python3
-  ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/share/scan-view $out/bin
-    cp -R clang/tools/scan-view/share/* $out/share/scan-view
-    cp -R clang/tools/scan-view/bin/* $out/bin/scan-view
-    cp -R clang/tools/scan-build/* $out
-
-    rm $out/bin/*.bat $out/libexec/*.bat $out/CMakeLists.txt
-
-    wrapProgram $out/bin/scan-build \
-      --add-flags "--use-cc=${clang}/bin/clang" \
-      --add-flags "--use-c++=${clang}/bin/clang++" \
-      --add-flags "--use-analyzer='${llvmPackages.clang}/bin/clang'"
-  '';
-
-  meta = {
-    description = "Clang Static Analyzer";
-    longDescription = ''
-      The Clang Static Analyzer is a source code analysis tool that finds bugs
-      in C, C++, and Objective-C programs.
-    '';
-    homepage = "https://clang-analyzer.llvm.org/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8b248ec2a95..3c113d4efb43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3779,11 +3779,6 @@ with pkgs;
 
   clang-tools = llvmPackages.clang-tools;
 
-  clang-analyzer = callPackage ../development/tools/analysis/clang-analyzer {
-    llvmPackages = llvmPackages;
-    inherit (llvmPackages) clang;
-  };
-
   clazy = callPackage ../development/tools/analysis/clazy {
     stdenv = llvmPackages.stdenv;
   };
