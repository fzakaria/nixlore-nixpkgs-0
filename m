From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vmTools.fillDiskWithDebs: keep directory symlinks when unpacking
Date: Wed, 07 Oct 2026 21:41:13 +0000
Message-ID: <571513.patch.b4a516e93b6e@nixpkgs.nixlore.dev>
In-Reply-To: <571513@nixpkgs.nixlore.dev>
References: <571513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571513/commits/b4a516e93b6ec67a0554fc9c216765c13ec2ebc4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On merged-/usr distributions base-files ships /bin, /sbin and /lib as
symlinks into /usr. A package that still has a ./bin/ entry, such as
busybox-static on Ubuntu 24.04, was unpacked with plain tar, which
replaced the /bin symlink with an empty directory. /bin/sh was then
gone, and every maintainer script after it failed with "unable to
execute". `dpkg --install ... || true` hid that, so the image still
built.

Unpack with tar --keep-directory-symlink, which is what dpkg itself
does, and add a test that boots such an image and checks that /bin is a
symlink, /bin/sh runs and dpkg --audit has nothing to report.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix |  5 ++++-
 pkgs/build-support/vm/test.nix    | 22 ++++++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fdd10e2b5b7b..65511456ad4f 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -764,9 +764,12 @@ let
             # (which have lots of circular dependencies) from barfing.
             echo "unpacking Debs..."
 
+            # Keep directory symlinks such as /bin -> usr/bin on merged-/usr
+            # distributions: a package that still ships ./bin/ would otherwise
+            # replace the symlink with an empty directory, taking /bin/sh with it.
             for deb in "''${debsFlat[@]}"; do
               echo "$deb..."
-              dpkg-deb --extract "$deb" /mnt
+              dpkg-deb --fsys-tarfile "$deb" | tar -x --keep-directory-symlink -C /mnt
             done
 
             # Make the Nix store available in /mnt, because that's where the .debs live.
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index de9042ba18c6..066843999de8 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -8,6 +8,7 @@
 }:
 let
   inherit (vmTools)
+    diskImageFuns
     diskImages
     makeImageTestScript
     runInLinuxImage
@@ -63,6 +64,27 @@ in
       ''
   );
 
+  # A package that still ships ./bin/ must leave the /bin -> usr/bin symlink
+  # alone, and every package's maintainer scripts have to have run.
+  checkMergedUsrInUbuntu = runInLinuxImage (
+    runCommand "check-merged-usr"
+      {
+        diskImage = diskImageFuns.ubuntu2404x86_64 { extraPackages = [ "busybox-static" ]; };
+        diskImageFormat = "qcow2";
+        memSize = 512;
+      }
+      ''
+        test -L /bin
+        /bin/sh -c true
+        audit=$(dpkg --audit)
+        if [ -n "$audit" ]; then
+          echo "$audit" >&2
+          exit 1
+        fi
+        mkdir $out
+      ''
+  );
+
   # RPM-based distros
   testFedora42Image = makeImageTestScript diskImages.fedora42x86_64;
   testFedora43Image = makeImageTestScript diskImages.fedora43x86_64;
