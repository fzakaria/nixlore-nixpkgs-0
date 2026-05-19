From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixpkgs-plugin-update: preserve slash tags
Date: Tue, 19 May 2026 16:36:10 +0000
Message-ID: <521998.patch.36dcb30ca2d5@nixpkgs.nixlore.dev>
In-Reply-To: <521998@nixpkgs.nixlore.dev>
References: <521998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521998/commits/36dcb30ca2d5832859f9795b623ae5fa6fa0fd8c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixpkgs_plugin_update/__init__.py          | 14 ++++++++++++--
 .../nixpkgs-plugin-update/tests/test_github.py     | 10 ++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index 6afe8aed52e3..4b205624417d 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -25,7 +25,7 @@ from multiprocessing.dummy import Pool
 from pathlib import Path
 from tempfile import NamedTemporaryFile
 from typing import Any, Callable
-from urllib.parse import urljoin, urlparse, urlsplit
+from urllib.parse import unquote, urljoin, urlparse, urlsplit
 
 import git
 from packaging.version import InvalidVersion, parse as parse_version
@@ -143,6 +143,16 @@ def first_release_tag(tags: list[str]) -> str | None:
     return None
 
 
+def tag_from_github_atom_href(href: str) -> str | None:
+    path = urlparse(href).path
+    marker = "/releases/tag/"
+    if marker in path:
+        return unquote(path.split(marker, 1)[1])
+
+    tag_name = Path(path).name
+    return unquote(tag_name) if tag_name else None
+
+
 class Repo:
     def __init__(self, uri: str, branch: str) -> None:
         self.uri = uri
@@ -359,7 +369,7 @@ class RepoGitHub(Repo):
             if not href:
                 continue
 
-            tag_name = Path(urlparse(href).path).name
+            tag_name = tag_from_github_atom_href(href)
             if tag_name:
                 tags.append(tag_name)
 
diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
index caa5e642df1d..4f4b6d748418 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/tests/test_github.py
@@ -9,8 +9,12 @@ import pytest
 import nixpkgs_plugin_update as update
 from helpers import (
     GITHUB_REPO_URL,
+    GITHUB_TAGS_ATOM_URL,
     BinaryResponse,
     JsonResponse,
+    graphql_tags,
+    atom_feed,
+    git_ls_remote_tags,
 )
 
 
@@ -262,10 +266,12 @@ def test_github_get_latest_tag_raises_on_bad_auth(
 
 def test_github_recent_tags_parses_atom_feed(monkeypatch: pytest.MonkeyPatch) -> None:
     repo = update.RepoGitHub("owner", "repo", "")
-    urlopen = Mock(return_value=BinaryResponse(atom_feed("nightly", "v1.2.3")))
+    urlopen = Mock(
+        return_value=BinaryResponse(atom_feed("nightly", "v1.2.3", "release/1.2.3"))
+    )
     monkeypatch.setattr(update.urllib.request, "urlopen", urlopen)
 
-    assert repo._get_recent_tags_from_atom() == ["nightly", "v1.2.3"]
+    assert repo._get_recent_tags_from_atom() == ["nightly", "v1.2.3", "release/1.2.3"]
     request = urlopen.call_args.args[0]
     assert isinstance(request, urllib.request.Request)
     assert request.full_url == GITHUB_TAGS_ATOM_URL
