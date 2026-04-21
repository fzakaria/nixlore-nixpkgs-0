From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] copyfile: skip DECMPFS on iOS
Date: Tue, 21 Apr 2026 14:27:25 +0000
Message-ID: <512100.patch.ead10c2956a4@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/ead10c2956a4c72aecfa878df51e1e60ecb70219
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iOS defines VOL_CAP_FMT_DECMPFS_COMPRESSION but lacks decmpfs.h
transitive headers; hoist <TargetConditionals.h> above the guard.
---
 .../darwin/by-name/co/copyfile/package.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix b/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
index f76e5beaa766..4f17fdc97811 100644
--- a/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
+++ b/pkgs/os-specific/darwin/by-name/co/copyfile/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkAppleDerivation,
   sourceRelease,
   stdenvNoCC,
@@ -70,6 +71,19 @@ mkAppleDerivation {
 
   xcodeHash = "sha256-SYW6pBlCQkcbkBqCq+W/mDYZZ7/co2HlPZwXzgh/LnI=";
 
+  # on iOS decmpfs.h pulls in <sys/kdebug.h>, <sys/kernel_types.h>,
+  # and <sys/vnode.h>. None of those are in the iOS SDK.
+  # Upstream includes <TargetConditionals.h> after the DECMPFS block,
+  # so this move it above in order for TARGET_OS_IPHONE to work.
+  # b/c decmpfs.h is skipped, we need to pull <stdbool.h> manually.
+  postPatch = lib.optionalString stdenvNoCC.hostPlatform.isiOS ''
+    substituteInPlace copyfile.c \
+      --replace-fail '#ifdef VOL_CAP_FMT_DECMPFS_COMPRESSION' \
+                     '#include <TargetConditionals.h>
+    #include <stdbool.h>
+    #if defined(VOL_CAP_FMT_DECMPFS_COMPRESSION) && !TARGET_OS_IPHONE'
+  '';
+
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   meta.description = "Darwin file copying library";
