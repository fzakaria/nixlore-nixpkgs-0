From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Containerd: Add test for absolute symlink for /etc/group
Date: Thu, 22 Jan 2026 16:56:30 +0000
Message-ID: <482748.patch.10ce6a650209@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748/commits/10ce6a6502096937f9bc6608159cc323df3e05fb
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containerd.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/containerd.nix b/nixos/tests/containerd.nix
index b8abd067d5ce..5b529f6e5565 100644
--- a/nixos/tests/containerd.nix
+++ b/nixos/tests/containerd.nix
@@ -1,15 +1,18 @@
 { lib, pkgs, ... }:
 
 let
-  # Create passwd file
+  # Create passwd + group files - for symlink to absolute /nix/store/... paths
   etcFiles = pkgs.runCommand "containerd-symlink-passwd" { } ''
-        mkdir -p $out/etc
-        cat > $out/etc/passwd <<'EOF'
-    root:x:0:0:root:/root:/bin/sh
-    testuser:x:1000:0:test user:/home/testuser:/bin/sh
+            mkdir -p $out/etc
+            cat > $out/etc/passwd <<'EOF'
+        root:x:0:0:root:/root:/bin/sh
+        testuser:x:1000:0:test user:/home/testuser:/bin/sh
+        EOF
+
+            cat > $out/etc/group <<'EOF'
+    root:x:0:
     EOF
   '';
-
   passwdSymlinkImage = pkgs.dockerTools.buildLayeredImage {
     name = "nixos-symlink-passwd-test";
     tag = "latest";
@@ -24,10 +27,13 @@ let
       rm -f etc/passwd
       ln -sf ${etcFiles}/etc/passwd etc/passwd
       test -L etc/passwd
+
+      ln -sf ${etcFiles}/etc/group  etc/group
+      test -L etc/group
     '';
 
     config = {
-      # Forces containerd to read /etc/passwd in the rootfs
+      # Forces containerd to read /etc/passwd and group in the rootfs
       User = "testuser";
       Cmd = [
         "/bin/sh"
