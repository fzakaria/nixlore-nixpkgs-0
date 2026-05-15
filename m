From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeak: fix build with gcc 15
Date: Fri, 15 May 2026 06:46:53 +0000
Message-ID: <520339.patch.198c242e5046@nixpkgs.nixlore.dev>
In-Reply-To: <520339@nixpkgs.nixlore.dev>
References: <520339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520339/commits/198c242e5046fa1cf1de0c36d0b43aa514e524a8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 201cd7c7bbf2..fad38fd45b47 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -174,7 +174,11 @@ stdenv.mkDerivation {
   #   ld: vm/vm.a(cogit.o):spur64src/vm/cogitX64SysV.c:2552: multiple definition of
   #       `traceStores'; vm/vm.a(gcc3x-cointerp.o):spur64src/vm/cogit.h:140: first defined here
   env.NIX_CFLAGS_COMPILE = toString (
-    [ "-fcommon" ]
+    [
+      "-fcommon"
+      # C23 default rejects implicit declarations (e.g. close() without <unistd.h>).
+      "-std=gnu17"
+    ]
     ++ (lib.optionals stdenv.cc.isClang [
       # LLVM 16 turned these into errors (rightly, perhaps.)
       # Allow this package to continue to build despite this change.
