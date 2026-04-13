From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_9: 9.0.1 -> 9.0.2
Date: Mon, 13 Apr 2026 12:01:48 +0000
Message-ID: <509540.patch.fba69d970525@nixpkgs.nixlore.dev>
In-Reply-To: <509540@nixpkgs.nixlore.dev>
References: <509540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509540/commits/fba69d970525ac10da9d23ed49b1b2218c57bdd9
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_9/examples.nix             | 16 ++++++++--------
 pkgs/by-name/ba/bazel_9/package.nix              |  4 ++--
 .../ba/bazel_9/patches/default_bash.patch        | 11 ++++++++---
 3 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_9/examples.nix b/pkgs/by-name/ba/bazel_9/examples.nix
index e820e6f9268b..28984c3e0d6e 100644
--- a/pkgs/by-name/ba/bazel_9/examples.nix
+++ b/pkgs/by-name/ba/bazel_9/examples.nix
@@ -62,10 +62,10 @@ in
     bazelVendorDepsFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-MRm+Pm5mDXys8erQLKHRSClFzxWIYU7Y/otKxl5sJQg=";
-          aarch64-linux = "sha256-cJuNZapJ8LvfPRdv5V9iuy0xxCxLFI5uWTLtAa6bE/w=";
-          x86_64-darwin = "sha256-fOLRQIiRq7BATULy7W90bQ/DrW3Fn7vLut6fKFSoQDA=";
-          x86_64-linux = "sha256-nSe0ywhsTJz6ycqTZaUKfnOvpJOmwip8hYXck9HtW2Q=";
+          aarch64-darwin = "sha256-aNqtLlpYzz2lBJBHUOUDRkm0Cvd9tTnueNtFNQ8YN5M=";
+          aarch64-linux = "sha256-PCTqHbxymG26fo7I9czoklECcB9EbSDk/gfVMuzQr2Y=";
+          x86_64-darwin = "sha256-ZMIK/8UcBuG1vcHv5qkGwjynsLx4ZLeKcTyXiY2O2j4=";
+          x86_64-linux = "sha256-jGFgm5OpcNIT30HPe7IQPIroT+7387PopCgXn6RonL0=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
@@ -139,10 +139,10 @@ in
     bazelVendorDepsFOD = {
       outputHash =
         {
-          aarch64-darwin = "sha256-6rUV8UMjFZXA053BXIruK8+OEturmtz+YeAlkivePdA=";
-          aarch64-linux = "sha256-/mv7HVsx97RLzYl12WwsI2gYf0qBr+78B5NiEpTRyrc=";
-          x86_64-darwin = "sha256-BpQFhalV5AfYSjWQp+9lxOnfbaD/NADtvrNMqznEojM=";
-          x86_64-linux = "sha256-uutDUAHYecqDYmS90jZfZ8IrhSzpWB6WgcsZPlRJVaM=";
+          aarch64-darwin = "sha256-TfOAGMw2UDbZAM2zzxfhgSnCuGjb3fIABOPalzctFtE=";
+          aarch64-linux = "sha256-A1cW9U2nYwbmqYNUNmLxWF+Xh0ZduLKzOUR4Hp6O8NU=";
+          x86_64-darwin = "sha256-h3DjPeZvF2q1Y8khO0RwiayyU2YFneNmp2vHZRrEGS8=";
+          x86_64-linux = "sha256-uKcfQBfw+Dkf3OS3yOlEBpPnn5mCxL89mpzXY5BkUqA=";
         }
         .${stdenv.hostPlatform.system};
       outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 3adbe137608a..62183a95b7eb 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -29,7 +29,7 @@
   cctools,
   # Allow to independently override the jdks used to build and run respectively
   jdk_headless,
-  version ? "9.0.1",
+  version ? "9.0.2",
 }:
 
 let
@@ -89,7 +89,7 @@ let
 
   src = fetchzip {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-tdrSgtIXi8Xd03BgxLRWhw1bB1Zhuo0E2pWMCskBDG8=";
+    hash = "sha256-moBGuhuLjdvQWq+8ZKNncRIM9QKVOdHNV++A57RDYuA=";
     stripRoot = false;
   };
 
diff --git a/pkgs/by-name/ba/bazel_9/patches/default_bash.patch b/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
index a43a9f0aefd1..3f8d45b551d0 100644
--- a/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
+++ b/pkgs/by-name/ba/bazel_9/patches/default_bash.patch
@@ -1,21 +1,26 @@
 diff --git a/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java b/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
-index a982b782e1..d49b047074 100644
+index 8ac0c2bb97..6e0030f424 100644
 --- a/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
 +++ b/src/main/java/com/google/devtools/build/lib/bazel/rules/BazelRuleClassProvider.java
-@@ -89,13 +89,13 @@ public class BazelRuleClassProvider {
+@@ -87,16 +87,16 @@ public class BazelRuleClassProvider {
      public boolean useStrictActionEnv;
    }
  
 -  private static final PathFragment FALLBACK_SHELL = PathFragment.create("/bin/bash");
 +  private static final PathFragment FALLBACK_SHELL = PathFragment.create("@defaultBash@");
  
-   public static final ImmutableMap<OS, PathFragment> SHELL_EXECUTABLE =
+   @VisibleForTesting
+   public static final ImmutableMap<OS, PathFragment> SHELL_EXECUTABLES =
        ImmutableMap.<OS, PathFragment>builder()
            .put(OS.WINDOWS, PathFragment.create("c:/msys64/usr/bin/bash.exe"))
 -          .put(OS.FREEBSD, PathFragment.create("/usr/local/bin/bash"))
 -          .put(OS.OPENBSD, PathFragment.create("/usr/local/bin/bash"))
+-          .put(OS.LINUX, PathFragment.create("/bin/bash"))
+-          .put(OS.DARWIN, PathFragment.create("/bin/bash"))
 +          .put(OS.FREEBSD, PathFragment.create("@defaultBash@"))
 +          .put(OS.OPENBSD, PathFragment.create("@defaultBash@"))
++          .put(OS.LINUX, PathFragment.create("@defaultBash@"))
++          .put(OS.DARWIN, PathFragment.create("@defaultBash@"))
            .put(OS.UNKNOWN, FALLBACK_SHELL)
            .buildOrThrow();
  
