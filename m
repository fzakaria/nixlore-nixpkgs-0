From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: use /run/wrappers/bin/umount when available
Date: Sat, 23 May 2026 12:41:43 +0000
Message-ID: <523349.patch.e08abe78d91f@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349/commits/e08abe78d91f16ad35039be0ac86dc0683c8b00d
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User mount units needs umount to have its suid
bit set in order to work.

fixes #523343
---
 pkgs/os-specific/linux/systemd/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e589188a6099..d87da6fb4e6b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -15,6 +15,7 @@
   gperf,
   glibcLocales,
   autoPatchelfHook,
+  writeScript,
 
   # glib is only used during tests (test-bus-gvariant, test-bus-marshal)
   glib,
@@ -433,8 +434,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "nologin-path" "${lib.getOutput "login" util-linux}/bin/nologin")
 
     # Mount
-    (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
-    (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
+    (lib.mesonOption "mount-path" "/run/wrappers/bin/mount")
+    (let
+      umount-wrapped = writeScript "umount-wrapped" ''
+        #!/bin/sh
+        [ -k /run/wrappers/bin/umount ] && exec /run/wrappers/bin/umount "$@"
+        [ -k /usr/bin/umount ] && exec /usr/bin/umount "$@"
+        exec "${lib.getOutput "mount" util-linux}/bin/umount" "$@"
+    '';
+    in lib.mesonOption "umount-path" "${umount-wrapped}")
 
     # Swap
     (lib.mesonOption "swapon-path" "${lib.getOutput "swap" util-linux}/sbin/swapon")
