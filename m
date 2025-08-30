From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zig.hook: Add flags for cross compilation
Date: Sat, 30 Aug 2025 13:27:04 +0000
Message-ID: <438621.patch.0d01260ca0bc@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621/commits/0d01260ca0bcaef9a7be27cbe985dd14713191dd
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/hook.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index b199728eb7bd..ca6e83ac4f3d 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  targetPackages,
   makeSetupHook,
   zig,
   stdenv,
@@ -47,7 +48,12 @@ makeSetupHook {
           else
             "-Drelease-safe=true";
       in
-      [
+      lib.optionals (stdenv.hostPlatform.zigTarget != stdenv.targetPlatform.zigTarget) [
+        # FIXME: These break DT_RUNPATH for some reason
+        "-Dtarget=${stdenv.targetPlatform.zigTarget}"
+        "-Ddynamic-linker=$(echo ${targetPackages.stdenv.cc.bintools.dynamicLinker})" # Expands wildcard
+      ]
+      ++ [
         "-Dcpu=baseline"
         releaseType
       ];
