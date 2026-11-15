From: "Zahary Karadjov" <zahary@metacraft-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: use a per-run temp root in test_tmpdir
Date: Sun, 15 Nov 2026 23:33:23 +0000
Message-ID: <588801.patch.c655af31841e@nixpkgs.nixlore.dev>
In-Reply-To: <588801@nixpkgs.nixlore.dev>
References: <588801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588801/commits/c655af31841e268a3edb2ed7f77f443963844d80
X-GitHub-Login: zah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_make_tmpdir used the fixed paths /tmp/not-too-long and /tmp/longggg…
and never removed them. On a builder without a sandbox (Darwin with
sandbox = false) /tmp is shared by every build user, so the directory
stays owned by whichever nixbld user created it first, and the test then
fails for every other build user with a PermissionError or a different
temp dir being selected.

Create both roots under a TemporaryDirectory owned by the test run, so
they are unique, owned by the running user and cleaned up afterwards.
The assertions are unchanged.
---
 .../nixos-rebuild-ng/src/tests/test_tmpdir.py | 43 +++++++++++--------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
index 51c2956bb5c1..01b2ed673fee 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
@@ -31,20 +31,29 @@ def test_make_tmpdir() -> None:
 
     assert_tmpdir(tmp)
 
-    # Test with a short system temp dir. We should use it unmodified.
-    short_tempdir = "/tmp/not-too-long"
-    with tempfile_tempdir(short_tempdir):
-        tmpdir = make_tmpdir()
-        tmp = Path(tmpdir.name)
-
-        assert tmp.parent == Path(short_tempdir)
-        assert_tmpdir(tmp)
-
-    # Test with a long system temp dir. We should ignore
-    # it and fall back to something short enough for OpenSSH to
-    # create sockets in.
-    with tempfile_tempdir("/tmp/long" + ("g" * MAX_TMPDIR_LENGTH)):
-        tmpdir = make_tmpdir()
-        tmp = Path(tmpdir.name)
-
-        assert_tmpdir(tmp)
+    # Both system temp dirs below are created fresh by this test and removed
+    # when it ends. A fixed path such as /tmp/not-too-long is shared by every
+    # build on the machine: where builds run unsandboxed under several build
+    # users (e.g. Darwin with `sandbox = false`), it stays owned by whichever
+    # user created it first, and every other user then fails to create a
+    # temporary directory in it. /tmp is the parent on purpose, because the
+    # default temp dir may itself be too long.
+    with tempfile.TemporaryDirectory(prefix="nr-", dir="/tmp") as owned:
+        # Test with a short system temp dir. We should use it unmodified.
+        short_tempdir = owned
+        with tempfile_tempdir(short_tempdir):
+            tmpdir = make_tmpdir()
+            tmp = Path(tmpdir.name)
+
+            assert tmp.parent == Path(short_tempdir)
+            assert_tmpdir(tmp)
+
+        # Test with a long system temp dir. We should ignore
+        # it and fall back to something short enough for OpenSSH to
+        # create sockets in.
+        long_tempdir = str(Path(owned) / ("long" + ("g" * MAX_TMPDIR_LENGTH)))
+        with tempfile_tempdir(long_tempdir):
+            tmpdir = make_tmpdir()
+            tmp = Path(tmpdir.name)
+
+            assert_tmpdir(tmp)
