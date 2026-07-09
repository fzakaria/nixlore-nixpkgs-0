From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 14:53:37 +0000
Message-ID: <540017.patch.b4be96f0f037@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017/commits/b4be96f0f0374a3f4a37b505f351d03c16c53989
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/tests/test_tmpdir.py | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
index 5735e7b979f3..4ade9fd9b34f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
@@ -8,23 +8,15 @@ from nixos_rebuild.tmpdir import MAX_TMPDIR_LENGTH, make_tmpdir
 
 
 @contextlib.contextmanager
-def system_tempdir(path: Path) -> typing.Generator[None]:
-    path.mkdir(exist_ok=True)
-
-    # `tempfile` caches the tempdir, you must clear it for it to recompute.
-    tempfile.tempdir = None
-
-    og_tmpdir = os.environ.get("TMPDIR")
-
+def tempfile_tempdir(path: str) -> typing.Generator[None]:
+    Path(path).mkdir(exist_ok=True)
     try:
-        os.environ["TMPDIR"] = str(path)
-        assert Path(tempfile.gettempdir()) == path
+        og_tmpdir = tempfile.tempdir
+        tempfile.tempdir = path
+        assert tempfile.gettempdir() == path
         yield
     finally:
-        if og_tmpdir is None:
-            del os.environ["TMPDIR"]
-        else:
-            os.environ["TMPDIR"] = og_tmpdir
+        tempfile.tempdir = og_tmpdir
 
 
 def test_make_tmpdir() -> None:
@@ -36,7 +28,7 @@ def test_make_tmpdir() -> None:
     assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH
 
     # Test with a short system temp dir. We should use it unmodified.
-    with system_tempdir(Path("/tmp/not-too-long")):
+    with tempfile_tempdir("/tmp/not-too-long"):
         tmpdir = make_tmpdir()
         tmp = Path(tmpdir.name)
 
@@ -47,7 +39,7 @@ def test_make_tmpdir() -> None:
     # Test with a long system temp dir. We should ignore
     # it and fall back to something short enough for OpenSSH to
     # create sockets in.
-    with system_tempdir(Path("/tmp/long" + ("g" * MAX_TMPDIR_LENGTH))):
+    with tempfile_tempdir("/tmp/long" + ("g" * MAX_TMPDIR_LENGTH)):
         tmpdir = make_tmpdir()
         tmp = Path(tmpdir.name)
 
