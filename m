From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghc: use quick flavour on loongarch64-linux
Date: Fri, 20 Nov 2026 22:29:01 +0000
Message-ID: <591044.patch.d9300dd352d3@nixpkgs.nixlore.dev>
In-Reply-To: <591044@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044/commits/d9300dd352d3b927571149ba88fdbe8fc3b93866
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/common-hadrian.nix           | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4fcdf3f1e462..d726f7bf80f3 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -59,9 +59,22 @@
   enableRelocatedStaticLibs ?
     stdenv.targetPlatform != stdenv.hostPlatform && !stdenv.targetPlatform.isWindows,
 
+  # Base Hadrian flavour to use.
+  # TODO(@sternenseemann): does using the static flavour make sense?
+  baseFlavour ?
+    if
+      useLLVM
+      && stdenv.targetPlatform.isLoongArch64
+      && stdenv.targetPlatform.isLinux
+      && lib.versionAtLeast version "9.12"
+    then
+      "quick"
+    else
+      "release",
+
   # Exceeds Hydra output limit (at the time of writing ~3GB) when cross compiled to riscv64.
   # A riscv64 cross-compiler fits into the limit comfortably.
-  enableProfiledLibs ? !stdenv.hostPlatform.isRiscV64,
+  enableProfiledLibs ? !stdenv.hostPlatform.isRiscV64 && baseFlavour != "quick",
 
   # Whether to build dynamic libs for the standard library (on the target
   # platform). Static libs are always built.
@@ -103,8 +116,6 @@
   # transformers as accepted by hadrian.
   ghcFlavour ?
     let
-      # TODO(@sternenseemann): does using the static flavour make sense?
-      baseFlavour = "release";
       # Note: in case hadrian's flavour transformers cease being expressive
       # enough for us, we'll need to resort to defining a "nixpkgs" flavour
       # in hadrianUserSettings and using that instead.
@@ -928,6 +939,7 @@ stdenv.mkDerivation (
       inherit llvmPackages;
       inherit enableShared;
       inherit enableProfiledLibs;
+      inherit baseFlavour;
       inherit hasHaddock;
 
       # Expose hadrian used for bootstrapping, for debugging purposes
