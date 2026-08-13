From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_{18,19,20,21,22}.libllvm: backport Darwin triple parsing
Date: Thu, 13 Aug 2026 00:03:26 +0000
Message-ID: <552069.patch.6fb7a4dc0c9b@nixpkgs.nixlore.dev>
In-Reply-To: <552069@nixpkgs.nixlore.dev>
References: <552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552069/commits/6fb7a4dc0c9ba446ba0968bd046601a2e5903571
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes breakage on triples for macOS 27, which aligned the Darwin
version with the OS version (darwin26 is macOS 27, but so is darwin27,
which will be incorrectly interpreted as macOS 28 without this patch).
This is probably harmless in most cases, but it causes a test failure in
LLVM’s test suite when running under macOS 27.
---
 .../llvm/backport-darwin-triple-parsing.patch | 34 +++++++++++++++++++
 .../llvm/backport-darwin-triple-parsing.patch | 31 +++++++++++++++++
 .../compilers/llvm/common/llvm/default.nix    |  7 ++++
 .../compilers/llvm/common/patches.nix         | 11 ++++++
 4 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/llvm/21/llvm/backport-darwin-triple-parsing.patch

diff --git a/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..9426f99512b7
--- /dev/null
+++ b/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Tue, 11 Aug 2026 20:12:42 -0400
+Subject: [PATCH] backport-darwin-triple-parsing
+
+---
+ lib/TargetParser/Triple.cpp | 10 ++++++++--
+ 1 file changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
+index 0bbe8a3cedfd..4143c3eac05d 100644
+--- a/lib/TargetParser/Triple.cpp
++++ b/lib/TargetParser/Triple.cpp
+@@ -1253,9 +1253,15 @@ bool Triple::getMacOSXVersion(VersionTuple &Version) const {
+     }
+     if (Version.getMajor() <= 19) {
+       Version = VersionTuple(10, Version.getMajor() - 4);
+-    } else {
+-      // darwin20+ corresponds to macOS 11+.
++    } else if (Version.getMajor() < 25) {
++      // darwin20-24 corresponds to macOS 11-15.
+       Version = VersionTuple(11 + Version.getMajor() - 20);
++    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
++      // darwin25-26 corresponds to macOS 26-27.
++      Version = VersionTuple(Version.getMajor() + 1);
++    } else {
++      // Starting with darwin27, it naturally corresponds to the same macOS
++      // version.
+     }
+     break;
+   case MacOSX:
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/llvm/21/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/llvm/21/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..7f2cc06b51d4
--- /dev/null
+++ b/pkgs/development/compilers/llvm/21/llvm/backport-darwin-triple-parsing.patch
@@ -0,0 +1,31 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Tue, 11 Aug 2026 20:19:29 -0400
+Subject: [PATCH] backport-darwin-triple-parsing
+
+---
+ lib/TargetParser/Triple.cpp | 7 +++++--
+ 1 file changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
+index 0584c941d2e6..30cf78dbaabc 100644
+--- a/lib/TargetParser/Triple.cpp
++++ b/lib/TargetParser/Triple.cpp
+@@ -1449,9 +1449,12 @@ bool Triple::getMacOSXVersion(VersionTuple &Version) const {
+     } else if (Version.getMajor() < 25) {
+       // darwin20-24 corresponds to macOS 11-15.
+       Version = VersionTuple(11 + Version.getMajor() - 20);
+-    } else {
+-      // darwin25 corresponds with macOS26+.
++    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
++      // darwin25-26 corresponds to macOS 26-27.
+       Version = VersionTuple(Version.getMajor() + 1);
++    } else {
++      // Starting with darwin27, it naturally corresponds to the same macOS
++      // version.
+     }
+     break;
+   case MacOSX:
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 74badbfbd169..398a70ef6d19 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -250,6 +250,13 @@ stdenv.mkDerivation (
           stripLen = 1;
           hash = "sha256-HHVMVL7ZWiZkbfnD37zYxFWnfvI3LNS0Z2oFHhOaZsU=";
         })
+      ]
+      ++ lib.optionals (lib.versionOlder release_version "23") [
+        # As of macOS 27 (and iOS 27, etc), the Darwin version number is the same as the OS version number.
+        # This change breaks target parsing because `darwin27` is incorrectly interpreted as macOS 28.
+        # This patch is a backport of the target parsing changes in LLVM 23, which fixes the problem.
+        # Hopefully, Apple does not change the version number scheme again any time soon.
+        (getVersionFile "llvm/backport-darwin-triple-parsing.patch")
       ];
 
     nativeBuildInputs = [
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index b700709c18ab..1fb61da6b7bf 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -20,6 +20,17 @@
       path = ../18;
     }
   ];
+  "llvm/backport-darwin-triple-parsing.patch" = [
+    {
+      after = "18";
+      before = "21";
+      path = ../18;
+    }
+    {
+      after = "21";
+      path = ../21;
+    }
+  ];
   "llvm/gnu-install-dirs.patch" = [
     {
       after = "23";
