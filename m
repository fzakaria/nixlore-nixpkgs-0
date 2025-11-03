From: "Emily" <hello@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/customisation: make self spliced in scopes
Date: Mon, 03 Nov 2025 14:02:47 +0000
Message-ID: <458108.patch.f335a3353e39@nixpkgs.nixlore.dev>
In-Reply-To: <458108@nixpkgs.nixlore.dev>
References: <458108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458108/commits/f335a3353e397bb71e2549e95e86861d755ff7ed
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix                              | 2 +-
 pkgs/development/compilers/llvm/common/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 30747f7fde7e..e5f7a81bd221 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -726,7 +726,7 @@ rec {
         pkgsTargetTarget = otherSplices.selfTargetTarget;
       };
       spliced = extra spliced0 // spliced0 // keep self;
-      self = f self // {
+      self = f spliced0 // {
         newScope = scope: newScope (spliced // scope);
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 806cf214b4ea..623fe8e35940 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -278,7 +278,7 @@ makeScopeWithSplicing' {
 
       bintoolsNoLibc = wrapBintoolsWith {
         bintools = self.bintools-unwrapped;
-        libc = targetPackages.preLibcHeaders;
+        libc = targetPackages.preLibcHeaders or pkgs.preLibcHeaders;
       };
 
       bintools = wrapBintoolsWith {
