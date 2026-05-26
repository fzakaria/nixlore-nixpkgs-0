From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixpkgs-plugin-update: preserve slash tags
Date: Tue, 26 May 2026 16:19:53 +0000
Message-ID: <524502.patch.2d413a5e38c0@nixpkgs.nixlore.dev>
In-Reply-To: <524502@nixpkgs.nixlore.dev>
References: <524502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524502/commits/2d413a5e38c08b59e031e3cffe59ee463b63ac32
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixpkgs_plugin_update/__init__.py          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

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
 
