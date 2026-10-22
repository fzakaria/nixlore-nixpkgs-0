From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: tolerate read-only store in rich output doctests
Date: Thu, 22 Oct 2026 15:18:17 +0000
Message-ID: <577424.patch.44ede7c4b3d6@nixpkgs.nixlore.dev>
In-Reply-To: <577424@nixpkgs.nixlore.dev>
References: <577424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577424/commits/44ede7c4b3d618a637b52b3b11a42b237b58c056
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OutputBuffer.from_file() calls _chmod_readonly() on the bundled rich
output example files (example.canvas3d, example.mp4, ...). In nixpkgs
those live in the Nix store, not under SAGE_SRC, so the upstream
SAGE_SRC exemption does not apply. The chmod is expected to fail with
EPERM (the build user does not own store files), which upstream
ignores; but when the sandbox bind-mounts input paths read-only the
kernel returns EROFS first, which is not a PermissionError, and 49
doctests in backend_doctest.py, output_graphics3d.py and output_video.py
fail.

Skip the chmod when the file has no write bits (always true for store
paths) and ignore any OSError otherwise.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../patches/rich-output-read-only-store.patch | 25 +++++++++++++++++++
 pkgs/by-name/sa/sage/sage-src.nix             |  7 ++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sa/sage/patches/rich-output-read-only-store.patch

diff --git a/pkgs/by-name/sa/sage/patches/rich-output-read-only-store.patch b/pkgs/by-name/sa/sage/patches/rich-output-read-only-store.patch
new file mode 100644
index 000000000000..2f30a4f8d4f5
--- /dev/null
+++ b/pkgs/by-name/sa/sage/patches/rich-output-read-only-store.patch
@@ -0,0 +1,25 @@
+--- a/src/sage/repl/rich_output/buffer.py
++++ b/src/sage/repl/rich_output/buffer.py
+@@ -138,12 +138,18 @@
+             # files, as it will cause trouble when upgrading Sage
+             return
+         import stat
+-        mode = os.stat(filename).st_mode
+-        mode = stat.S_IMODE(mode) & ~(stat.S_IWUSR | stat.S_IWGRP | stat.S_IWOTH)
+-        # The file may already be read only for that user
++        old_mode = stat.S_IMODE(os.stat(filename).st_mode)
++        mode = old_mode & ~(stat.S_IWUSR | stat.S_IWGRP | stat.S_IWOTH)
++        if mode == old_mode:
++            # Already read only; nothing to do. This also avoids touching
++            # files on a read-only file system (e.g. a read-only
++            # installation of Sage), where chmod fails with EROFS.
++            return
++        # The file may not be owned by the user (EPERM) or may live on a
++        # read-only file system (EROFS)
+         try:
+             os.chmod(filename, mode)
+-        except PermissionError:
++        except OSError:
+             pass
+ 
+     def _repr_(self):
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index e017fdc8b73a..267d87e89ace 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -62,6 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/sagemath/sage/pull/42587
     ./patches/link-ntl-directly-for-ntl-cython-extensions.patch
 
+    # OutputBuffer.from_file chmods the bundled rich output example files,
+    # which live in the (possibly read-only mounted) Nix store. Only
+    # PermissionError was tolerated, so builders that mount store paths
+    # read-only fail ~49 doctests with EROFS.
+    # https://github.com/sagemath/sage/pull/43035
+    ./patches/rich-output-read-only-store.patch
+
     # https://github.com/sagemath/sage/pull/41637 causes problems when
     # docbuilding.
     (fetchpatch2 {
