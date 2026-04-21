From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] fixup! funkwhale: 2.0.17 -> 2.0.18
Date: Tue, 21 Apr 2026 10:18:10 +0000
Message-ID: <512046.patch.2c02dcfd3eea@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/2c02dcfd3eea1c3d62565062ccd31f426af4399d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../funkwhale/fix-root-filesystem-tests.patch | 36 -------------------
 pkgs/by-name/fu/funkwhale/package.nix         |  3 --
 2 files changed, 39 deletions(-)
 delete mode 100644 pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch

diff --git a/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch b/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch
deleted file mode 100644
index ee6308d84a02..000000000000
--- a/pkgs/by-name/fu/funkwhale/fix-root-filesystem-tests.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 23453fe10..05c15eeed 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -187,7 +187,7 @@ env = [
- ]
- 
- [tool.coverage.run]
--plugins = ["django_coverage_plugin"]
-+plugins = ["django_coverage_plugin", "pyfakefs"]
- source = ["funkwhale_api"]
- omit = [
-   "*migrations*",
-diff --git a/tests/music/test_views.py b/tests/music/test_views.py
-index 3fb2b3341..1a0fef505 100644
---- a/tests/music/test_views.py
-+++ b/tests/music/test_views.py
-@@ -20,6 +20,10 @@ from funkwhale_api.users import authentication as users_authentication
- 
- DATA_DIR = os.path.dirname(os.path.abspath(__file__))
- 
-+@pytest.fixture
-+def fake_fs(fs):
-+    fs.add_real_directory(DATA_DIR)
-+    yield fs
- 
- def test_artist_list_serializer(api_request, factories, logged_in_api_client):
-     tags = ["tag1", "tag2"]
-@@ -290,6 +294,7 @@ def test_serve_file_in_place_utf8(
-     assert path == expected.encode("utf-8")
- 
- 
-+@pytest.mark.usefixtures("fake_fs")
- @pytest.mark.parametrize(
-     "proxy,serve_path,expected",
-     [
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index 0f5e2e8c70e2..1621054bc378 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -50,9 +50,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # unicode-slugify was dropped from nixpkgs (#448893); replace with python-slugify
     ./replace-unicode-slugify.patch
 
-    # mock filesystem access in tests to avoid probing / in the build sandbox
-    ./fix-root-filesystem-tests.patch
-
     # compatibility with django-allauth >= 65.18
     ./django-allauth-compat.patch
 
