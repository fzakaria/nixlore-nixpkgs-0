From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] cc-wrapper: disable `-mno-omit-leaf-frame-pointer` on Clang for Windows
Date: Fri, 04 Dec 2026 15:37:14 +0000
Message-ID: <597544.patch.9fae773f351b@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/9fae773f351b19c3ed887d698c559b24352233fb
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this enabled causes Clang to crash when building Wine with LLVM
from Nixpkgs. This is a known issue upstream.

See: https://github.com/llvm/llvm-project/issues/149547
---
 pkgs/build-support/cc-wrapper/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0dacd8b93c53..7e1d3fe5edcc 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -914,9 +914,14 @@ stdenvNoCC.mkDerivation {
           !isFlang
           && enable_fp
           && (
-            targetPlatform.isx86_64
-            || targetPlatform.isAarch64
-            || (targetPlatform.isRiscV && (!isGNU || versionAtLeast ccVersion "15.1"))
+            # -mno-omit-leaf-frame-pointer causes Clang to crash when generating SEH unwind info.
+            # See: https://github.com/llvm/llvm-project/issues/149547
+            !(isClang && targetPlatform.isWindows)
+            && (
+              targetPlatform.isx86_64
+              || targetPlatform.isAarch64
+              || (targetPlatform.isRiscV && (!isGNU || versionAtLeast ccVersion "15.1"))
+            )
           );
       in
       optionalString enable_fp ''
