From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-slim: make all requisites overridable
Date: Sat, 07 Nov 2026 09:54:49 +0000
Message-ID: <584361.patch.2c2f3a06b813@nixpkgs.nixlore.dev>
In-Reply-To: <584361@nixpkgs.nixlore.dev>
References: <584361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584361/commits/2c2f3a06b813992b49d16d5b8c8ddf955e81760c
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, only `openssl` was overridable.
---
 pkgs/development/web/nodejs/nodejs.nix |  8 ++++----
 pkgs/development/web/nodejs/v22.nix    | 10 +++-------
 pkgs/development/web/nodejs/v24.nix    | 14 +++++---------
 pkgs/development/web/nodejs/v26.nix    | 10 +++-------
 4 files changed, 15 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 0e5b12cede81..c784adcdba26 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -4,7 +4,7 @@
   fetchurl,
   fetchpatch2,
   fetchFromGitHub,
-  python,
+  python3,
   abseil-cpp,
   ada,
   brotli,
@@ -272,7 +272,7 @@ let
         installShellFiles
         ninja
         pkgconf
-        python
+        python3
       ]
       ++ lib.optionals stdenv.buildPlatform.isDarwin [
         # gyp checks `sysctl -n hw.memsize` if `sys.platform == "darwin"`.
@@ -327,7 +327,7 @@ let
 
       dontDisableStatic = true;
 
-      configureScript = "${python.pythonOnBuildForHost.interpreter} configure.py";
+      configureScript = "${python3.pythonOnBuildForHost.interpreter} configure.py";
 
       # In order to support unsupported cross configurations, we copy some intermediate executables
       # from a native build and replace all the build-system tools with a script which simply touches
@@ -652,7 +652,7 @@ let
         knownVulnerabilities = lib.optional (lib.versionOlder version "22") "This NodeJS release has reached its end of life. See https://nodejs.org/en/about/releases/.";
       };
 
-      passthru.python = python; # to ensure nodeEnv uses the same version
+      passthru.python = python3; # to ensure nodeEnv uses the same version
     }
   );
 in
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 28deef60e0cd..400953846b8f 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -4,15 +4,11 @@
   buildPackages,
   callPackage,
   fetchpatch2,
-  openssl,
-  python3,
-}:
+  ...
+}@args:
 
 let
-  buildNodejs = callPackage ./nodejs.nix {
-    inherit openssl;
-    python = python3;
-  };
+  buildNodejs = callPackage ./nodejs.nix args;
 
   gypPatches =
     if stdenv.buildPlatform.isDarwin then
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index af63c71ef34d..5bacd4f2428f 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -1,21 +1,17 @@
 {
   lib,
   stdenv,
+  pinTolibcxx20 ? stdenv.hostPlatform.isDarwin, # libcxx21 makes FD tracking unreliable on Darwin
   buildPackages,
   callPackage,
   fetchpatch2,
-  openssl,
-  python3,
-}:
+  ...
+}@args:
 
 let
   buildNodejs = callPackage ./nodejs.nix (
-    {
-      inherit openssl;
-      python = python3;
-    }
-    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-      # libcxx21 makes FD tracking unreliable on Darwin. Pinning to libcxx20:
+    args
+    // lib.optionalAttrs pinTolibcxx20 {
       stdenv = buildPackages.llvmPackages_20.libcxxStdenv;
     }
   );
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 8f40046641f3..7d1f5ab76d97 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -4,15 +4,11 @@
   buildPackages,
   callPackage,
   fetchpatch2,
-  openssl,
-  python3,
-}:
+  ...
+}@args:
 
 let
-  buildNodejs = callPackage ./nodejs.nix {
-    inherit openssl;
-    python = python3;
-  };
+  buildNodejs = callPackage ./nodejs.nix args;
 
   gypPatches =
     if stdenv.buildPlatform.isDarwin then
