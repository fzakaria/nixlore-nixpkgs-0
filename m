From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: patch script interpreters before userspace builds
Date: Sun, 25 Oct 2026 09:27:26 +0000
Message-ID: <578710.patch.464c449ffd37@nixpkgs.nixlore.dev>
In-Reply-To: <578710@nixpkgs.nixlore.dev>
References: <578710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578710/commits/464c449ffd37e04465fb291c5aaeeb0f073530ff
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scripts makefile invokes zfs-tests.sh to prepare its constrained command
path during the build. Its /usr/bin/env shebang is unavailable in the build
sandbox, and Make ignores the resulting error. Prepare script interpreters
for userspace builds as already done for the kernel module.

Several of these scripts are also installed, including zfs_prepare_disk,
which zpool runs. Patching them for the build platform would leave
build-platform bash in cross-compiled outputs, and fixup does not re-patch
interpreters that already point into the store. Re-patch the installed
scripts for the host in postFixup, with bash available as a host input.

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/os-specific/linux/zfs/generic.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index f5ac85472a36..24bf03b6da0e 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -14,6 +14,7 @@ let
       configFile ? "all",
 
       # Userspace dependencies
+      bashNonInteractive,
       zlib,
       libuuid,
       python3,
@@ -111,6 +112,8 @@ let
             --replace-fail '"/usr/bin/env", "mount"'  '"${util-linux}/bin/mount", "-n"'
         ''
         + optionalString buildUser ''
+          # zfs-tests.sh runs during the build; postFixup re-patches the installed copies for the host
+          patchShebangs --build scripts
           substituteInPlace ./lib/libshare/os/linux/nfs.c --replace-fail "/usr/sbin/exportfs" "${
             # We don't *need* python support, but we set it like this to minimize closure size:
             # If it's disabled by default, no need to enable it, even if we have python enabled
@@ -180,9 +183,10 @@ let
           attr
           libtirpc
           pam
+          bashNonInteractive
+          openssl
+          curl
         ]
-        ++ optional buildUser openssl
-        ++ optional buildUser curl
         ++ optional (buildUser && enablePython) python3;
 
       # for zdb to get the rpath to libgcc_s, needed for pthread_cancel to work
@@ -290,6 +294,9 @@ let
           for i in $out/libexec/zfs/zpool.d/*; do
             sed -i '2i${path}' $i
           done
+        ''
+        + optionalString buildUser ''
+          patchShebangs --update --host $out/share/zfs $out/libexec/zfs
         '';
 
       outputs = [
