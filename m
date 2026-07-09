From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: refactor test_tmpdir.py
Date: Thu, 09 Jul 2026 14:53:38 +0000
Message-ID: <540017.patch.aead86a3b854@nixpkgs.nixlore.dev>
In-Reply-To: <540017@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017/commits/aead86a3b85421e1dc5d0075a9123afc558fdf61
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/tests/test_tmpdir.py | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
index 4ade9fd9b34f..51c2956bb5c1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
@@ -10,8 +10,8 @@ from nixos_rebuild.tmpdir import MAX_TMPDIR_LENGTH, make_tmpdir
 @contextlib.contextmanager
 def tempfile_tempdir(path: str) -> typing.Generator[None]:
     Path(path).mkdir(exist_ok=True)
+    og_tmpdir = tempfile.tempdir
     try:
-        og_tmpdir = tempfile.tempdir
         tempfile.tempdir = path
         assert tempfile.gettempdir() == path
         yield
@@ -20,21 +20,25 @@ def tempfile_tempdir(path: str) -> typing.Generator[None]:
 
 
 def test_make_tmpdir() -> None:
+    def assert_tmpdir(tmp: Path) -> None:
+        assert tmp.exists()
+        assert tmp.is_dir()
+        assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH
+
     # Basic test: whatever the default system temp dir happens to be.
     tmpdir = make_tmpdir()
     tmp = Path(tmpdir.name)
-    assert tmp.exists()
-    assert tmp.is_dir()
-    assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH
+
+    assert_tmpdir(tmp)
 
     # Test with a short system temp dir. We should use it unmodified.
-    with tempfile_tempdir("/tmp/not-too-long"):
+    short_tempdir = "/tmp/not-too-long"
+    with tempfile_tempdir(short_tempdir):
         tmpdir = make_tmpdir()
         tmp = Path(tmpdir.name)
 
-        assert tmp.exists()
-        assert tmp.is_dir()
-        assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH
+        assert tmp.parent == Path(short_tempdir)
+        assert_tmpdir(tmp)
 
     # Test with a long system temp dir. We should ignore
     # it and fall back to something short enough for OpenSSH to
@@ -43,6 +47,4 @@ def test_make_tmpdir() -> None:
         tmpdir = make_tmpdir()
         tmp = Path(tmpdir.name)
 
-        assert tmp.exists()
-        assert tmp.is_dir()
-        assert len(os.fsencode(str(tmp))) <= MAX_TMPDIR_LENGTH
+        assert_tmpdir(tmp)
