From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ddgs: replace primp with httpx
Date: Mon, 20 Oct 2025 19:31:43 +0000
Message-ID: <453960.patch.168284908196@nixpkgs.nixlore.dev>
In-Reply-To: <453960@nixpkgs.nixlore.dev>
References: <453960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453960/commits/168284908196d1e1e880ef060b1907cda14a7144
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ddgs/default.nix           | 15 ++++++-
 .../python-modules/ddgs/replace-primp.patch   | 39 +++++++++++++++++++
 2 files changed, 52 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/ddgs/replace-primp.patch

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index 807215234445..1ea9935b25e0 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   click,
-  primp,
   lxml,
   httpx,
   h2,
@@ -23,11 +22,23 @@ buildPythonPackage rec {
     hash = "sha256-NaOwklHea3TUDa2M23X549IiX5zP87N9qWKkr5PObLY=";
   };
 
+  patches = [
+    # We're removing the HTTP client primp below for security reasons,
+    # but can use the already included httpx instead.
+    # Note that while httpx is only used for HTTP/2 by upstream,
+    # it can handle HTTP/1.1 just fine as well.
+    ./replace-primp.patch
+  ];
+
+  pythonRemoveDeps = [
+    # primp requires a very outdated, potentially insecure version of boringssl
+    "primp"
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
     click
-    primp
     lxml
     httpx
     h2
diff --git a/pkgs/development/python-modules/ddgs/replace-primp.patch b/pkgs/development/python-modules/ddgs/replace-primp.patch
new file mode 100644
index 000000000000..b7c5ed81da6c
--- /dev/null
+++ b/pkgs/development/python-modules/ddgs/replace-primp.patch
@@ -0,0 +1,39 @@
+diff --git a/ddgs/base.py b/ddgs/base.py
+index e964511..34d1c4f 100644
+--- a/ddgs/base.py
++++ b/ddgs/base.py
+@@ -11,7 +11,7 @@ from typing import Any, Generic, Literal, TypeVar
+ from lxml import html
+ from lxml.etree import HTMLParser as LHTMLParser
+ 
+-from .http_client import HttpClient
++from .http_client2 import HttpClient2 as HttpClient
+ from .results import BooksResult, ImagesResult, NewsResult, TextResult, VideosResult
+ 
+ logger = logging.getLogger(__name__)
+diff --git a/ddgs/cli.py b/ddgs/cli.py
+index d295f77..38adb71 100644
+--- a/ddgs/cli.py
++++ b/ddgs/cli.py
+@@ -12,11 +12,11 @@ from typing import Any
+ from urllib.parse import unquote
+ 
+ import click
+-import primp
+ 
+ from . import __version__
+ from .ddgs import DDGS
+ from .utils import _expand_proxy_tb_alias, json_dumps
++from .http_client2 import HttpClient2
+ 
+ logger = logging.getLogger(__name__)
+ 
+@@ -101,7 +101,7 @@ def _sanitize_query(query: str) -> str:
+ 
+ def _download_file(url: str, dir_path: str, filename: str, proxy: str | None, verify: bool) -> None:
+     try:
+-        resp = primp.Client(proxy=proxy, impersonate="random", impersonate_os="random", timeout=10, verify=verify).get(
++        resp = HttpClient2(proxy=proxy, timeout=10, verify=verify).get(
+             url
+         )
+         if resp.status_code == 200:
