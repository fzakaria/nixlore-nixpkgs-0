From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] boehmgc: add initialMarkStackSize overrideable parameter
Date: Wed, 03 Sep 2025 18:58:59 +0000
Message-ID: <439943.patch.441705f190fd@nixpkgs.nixlore.dev>
In-Reply-To: <439943@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943/commits/441705f190fd566629133238ab30d2d09e6c83d0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boehmgc/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 145c34612b26..5755e462fad4 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -7,6 +7,15 @@
   enableLargeConfig ? false,
   enableMmap ? true,
   enableStatic ? false,
+  # Allows derivation users to increase the initial mark stack size to avoid stack overflows,
+  # since these inhibit parallel marking (see `GC_mark_some()` in `mark.c`.)
+  #
+  # Run Nix with the `GC_PRINT_STATS=1` environment set to check if the mark stack is too small.
+  # Look for messages such as `Mark stack overflow`, `No room to copy back mark stack`, and
+  # `Grew mark stack to ... frames`.
+  #
+  # If this parameter is set to `null`, the default from upstream is used, which is 4096 as of 8.2.8
+  initialMarkStackSize ? null,
   nixVersions,
 }:
 
@@ -57,7 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
         "NO_SOFT_VDB"
       );
 
-      cflagsExtra = noSoftVDB;
+      initialMarkStackSizeFlag = lib.optionals (initialMarkStackSize != null) [
+        "INITIAL_MARK_STACK_SIZE=${toString initialMarkStackSize}"
+      ];
+
+      cflagsExtra = noSoftVDB ++ initialMarkStackSizeFlag;
     in
     lib.optionals (cflagsExtra != [ ]) [
       "CFLAGS_EXTRA=${lib.concatMapStringsSep " " defineFlag cflagsExtra}"
