From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] [WIP] jetbrains.source: add --all option to fetch
Date: Thu, 02 Apr 2026 22:28:21 +0000
Message-ID: <506152.patch.1a57650acf85@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/1a57650acf854137d98f4fcfa51dc27d8a6a502e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/source/build.nix   | 4 +++-
 pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix | 6 ++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index 25fad6d8a231..a55e07f4776f 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -63,6 +63,7 @@ let
   bazelArgs = [
     #"--verbose_failures"
     #"--sandbox_debug"
+    "--enable_bzlmod"
     "--extra_toolchains=@@rules_java++toolchains+local_jdk//:all"
     # more flags are patched into the bazelrc files below
   ];
@@ -308,6 +309,7 @@ bazel.package {
   targets = [ bazelTarget ];
   registry = bazelRegistry;
   commandArgs = bazelArgs;
+  fetchAll = true;
 
   #patches = [
   #../patches/no-download.patch
@@ -372,7 +374,7 @@ bazel.package {
     outputHash =
       {
         aarch64-linux = ""; # TODO
-        x86_64-linux = "sha256-ZohckA5lbdvA5kIK9wQn1l9Z9W64KMRJF69J2tmBu0Q=";
+        x86_64-linux = "";
       }
       .${stdenv.hostPlatform.system};
     outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index c6d7e5ec2252..4a1ca001782f 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -19,6 +19,8 @@
   patches ? [ ],
   serverJavabase ? null,
   registry ? null,
+  # fetch all targets to repo cache when using bazelRepoCacheFOD
+  fetchAll ? false,
   bazelRepoCacheFOD ? {
     outputHash = null;
     outputHashAlgo = "sha256";
@@ -59,11 +61,11 @@ let
         inherit registry;
         inherit
           bazel
-          targets
           startupArgs
           serverJavabase
           ;
         command = "fetch";
+        targets = if fetchAll then [ "--all" ] else targets;
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
         bazelPreBuild = bazelPreBuild + ''
@@ -166,10 +168,10 @@ let
       targets
       startupArgs
       serverJavabase
-      commandArgs
       ;
     inherit installPhase;
     command = "build";
+    commandArgs = commandArgs ++ [ "--nofetch" ];
 
     passthru = passthru // {
       inherit bazelRepoCache bazelVendorDeps;
