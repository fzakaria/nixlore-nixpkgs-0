From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: 0.0.4148 -> 0.0.4298
Date: Sun, 08 Nov 2026 09:39:30 +0000
Message-ID: <584881.patch.3fe06282e47c@nixpkgs.nixlore.dev>
In-Reply-To: <584881@nixpkgs.nixlore.dev>
References: <584881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584881/commits/3fe06282e47c234fe078f7e965847de89d161ae0
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, switch to bazel_9 to compile as bazel_7 is getting
deprecated.
---
 pkgs/by-name/ve/verible/package.nix | 45 ++++++++++++-----------------
 1 file changed, 18 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index b6c40317dcfe..49eea1bc9c70 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildBazelPackage,
   fetchFromGitHub,
-  bazel_7,
+  bazel_9,
   jdk,
   bison,
   flex,
@@ -12,21 +12,25 @@
 }:
 
 let
-  system = stdenv.hostPlatform.system;
   registry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
-    rev = "6d7a78e3bb927a52e3e2a5087729f9136d35c084";
-    hash = "sha256-qH4MYS12oKni1JMtZEm7KEpK68CSr3/45aWGmxaydEE=";
+    rev = "0aeaaaeee4bb913e21853a0ee0b935b2c114ae3f";
+    hash = "sha256-OZjzzwO2+SmlhJvkTaW26gNvmZx0amCLF6e6MGJkRlI=";
   };
-  GIT_DATE = "2026-08-16";
-  GIT_VERSION = "v0.0-4148-g1ea007ec";
+  GIT_DATE = "2026-10-29";
+  GIT_VERSION = "v0.0-4298-g085eef05";
 in
 buildBazelPackage {
   pname = "verible";
 
+  # Derive nix package version from GIT_VERSION: "v1.2-345-abcde" -> "1.2.345"
+  version = builtins.concatStringsSep "." (
+    lib.take 3 (lib.drop 1 (builtins.splitVersion GIT_VERSION))
+  );
+
   env = {
-    # These environment variables are read in bazel/build-version.py to create
+    # These environment variables are read in bazel/build-version.sh to create
     # a build string shown in the tools --version output.
     # If env variables not set, it would attempt to extract it from .git/.
     inherit GIT_DATE GIT_VERSION;
@@ -37,19 +41,15 @@ buildBazelPackage {
     LIBTOOL = "${cctools}/bin/libtool";
   };
 
-  # Derive nix package version from GIT_VERSION: "v1.2-345-abcde" -> "1.2.345"
-  version = builtins.concatStringsSep "." (
-    lib.take 3 (lib.drop 1 (builtins.splitVersion GIT_VERSION))
-  );
-
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "verible";
     tag = GIT_VERSION;
-    hash = "sha256-6mKnmIIGu7PX6dOelPW6/9dacpqFOtPEC/0wCraoEAQ=";
+    hash = "sha256-GJQAMsFFmdEKJG29mhXj0/yCzAFhWAIik0fe4CfQ7N0=";
   };
 
-  bazel = bazel_7;
+  bazel = bazel_9;
+  strictActionEnv = false; # Because we call external flex, bison
   bazelFlags = [
     "--//bazel:use_local_flex_bison"
     "--registry"
@@ -57,19 +57,11 @@ buildBazelPackage {
   ];
 
   fetchAttrs = {
+    # on Darwin, absl pulls in some system header, breaking the layering_check.
     preInstall = ''
-      rm -rf $bazelOut/external/rules_shell~~sh_configure~local_config_shell
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      find $bazelOut/external/abseil-cpp~ -type f -name BUILD.bazel -exec sed -i -e 's/"layering_check",//g' {} \;
+      find $bazelOut/external/abseil-cpp* -type f -name BUILD.bazel -exec sed -i -e 's/"layering_check",//g' {} \;
     '';
-    hash =
-      {
-        aarch64-linux = "sha256-1jEiJJycHZ2LybV13AUCXjUbUTY1ZhH09aG9oVzOEto=";
-        x86_64-linux = "sha256-RXji3oV9ccUfje8+i73w7dox9e4wZH3KADJ+YecFgL4=";
-        aarch64-darwin = "sha256-mQM82RlRIyLRZeo5vQh+Bm7W+1eCmwj9yEYRe9blJFg=";
-      }
-      .${system} or (throw "No hash for system: ${system}");
+    hash = "sha256-Zz/WoHofZA4zVJB6BAxljtJqg6FlvbO7NjQIvP4431Q=";
   };
 
   nativeBuildInputs = [
@@ -82,7 +74,7 @@ buildBazelPackage {
   postPatch = ''
     patchShebangs \
       .github/bin/simple-install.sh \
-      bazel/build-version.py \
+      bazel/build-version.sh \
       bazel/sh_test_with_runfiles_lib.sh \
       verible/common/lsp/dummy-ls_test.sh \
       verible/common/tools/patch_tool_test.sh \
@@ -96,7 +88,6 @@ buildBazelPackage {
     patchShebangs $bazelOut/external/rules_cc*/cc/private/toolchain/generate_system_module_map.sh
   '';
 
-  removeRulesCC = false;
   bazelTargets = [ ":install-binaries" ];
   bazelBuildFlags = [ "-c opt" ];
 
