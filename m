From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixDependencies.boehmgc: use overrides to set initialMarkStackSize
Date: Wed, 03 Sep 2025 18:59:00 +0000
Message-ID: <439943.patch.021f672ff8c3@nixpkgs.nixlore.dev>
In-Reply-To: <439943@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943/commits/021f672ff8c385dd4f798b4b8beeb0ca0fe9efe8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix/dependencies.nix   | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
index 82f844f82887..7edd594c487a 100644
--- a/pkgs/tools/package-management/nix/dependencies.nix
+++ b/pkgs/tools/package-management/nix/dependencies.nix
@@ -8,19 +8,17 @@ regular@{
 
 {
   scopeFunction = scope: {
-    boehmgc =
-      (regular.boehmgc.override {
-        enableLargeConfig = true;
-      }).overrideAttrs
-        (attrs: {
-          # Increase the initial mark stack size to avoid stack
-          # overflows, since these inhibit parallel marking (see
-          # GC_mark_some()). To check whether the mark stack is too
-          # small, run Nix with GC_PRINT_STATS=1 and look for messages
-          # such as `Mark stack overflow`, `No room to copy back mark
-          # stack`, and `Grew mark stack to ... frames`.
-          NIX_CFLAGS_COMPILE = "-DINITIAL_MARK_STACK_SIZE=1048576";
-        });
+    boehmgc = regular.boehmgc.override {
+      enableLargeConfig = true;
+
+      # Increase the initial mark stack size to avoid stack overflows, since these inhibit parallel
+      # marking (see `GC_mark_some()` in `mark.c`).
+      #
+      # Run Nix with `GC_PRINT_STATS=1` set to see if the mark stack is too small.
+      # Look for messages such as `Mark stack overflow`, `No room to copy back mark stack`, and
+      # `Grew mark stack to ... frames`.
+      initialMarkStackSize = 1048576;
+    };
 
     aws-sdk-cpp =
       (regular.aws-sdk-cpp.override {
