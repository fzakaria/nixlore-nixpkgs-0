From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ddgs: 9.10.0 -> 9.11.4
Date: Thu, 05 Mar 2026 00:36:59 +0000
Message-ID: <496738.patch.3df30e8ae699@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738/commits/3df30e8ae699964644c41b235818b310ab872560
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/deedy5/ddgs/compare/v9.10.0...v9.11.4

primp was re-added as dependency as it is no longer a security
vulnerabilty
---
 .../python-modules/ddgs/default.nix           | 32 +++------------
 .../python-modules/ddgs/replace-primp.patch   | 39 -------------------
 2 files changed, 6 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ddgs/replace-primp.patch

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index 8f31b08c6882..6667d5bfd7e1 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -5,49 +5,29 @@
   setuptools,
   click,
   lxml,
-  httpx,
-  h2,
-  fake-useragent,
   versionCheckHook,
+  primp,
 }:
 
 buildPythonPackage rec {
   pname = "ddgs";
-  version = "9.10.0";
+  version = "9.11.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
     tag = "v${version}";
-    hash = "sha256-NNXGvDGynu6QtVqxVr74b/qehQ7qhq1NiVxyuKw2C4w=";
+    hash = "sha256-+UefNpWKq1Rcm90M+hQavEORYZF4FWC1FzH7TfAH6WA=";
   };
 
-  patches = [
-    # We're removing the HTTP client primp below for security reasons,
-    # but can use the already included httpx instead.
-    # Note that while httpx is only used for HTTP/2 by upstream,
-    # it can handle HTTP/1.1 just fine as well.
-    ./replace-primp.patch
-  ];
-
-  pythonRemoveDeps = [
-    # primp requires a very outdated, potentially insecure version of boringssl
-    "primp"
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     click
     lxml
-    httpx
-    h2
-    fake-useragent
-  ]
-  ++ httpx.optional-dependencies.http2
-  ++ httpx.optional-dependencies.socks
-  ++ httpx.optional-dependencies.brotli;
+    primp
+  ];
 
   nativeCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
@@ -55,7 +35,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "ddgs" ];
 
   meta = {
-    description = "D.D.G.S. | Dux Distributed Global Search. A metasearch library that aggregates results from diverse web search services";
+    description = "A metasearch library that aggregates results from diverse web search services";
     mainProgram = "ddgs";
     homepage = "https://github.com/deedy5/ddgs";
     changelog = "https://github.com/deedy5/ddgs/releases/tag/${src.tag}";
diff --git a/pkgs/development/python-modules/ddgs/replace-primp.patch b/pkgs/development/python-modules/ddgs/replace-primp.patch
deleted file mode 100644
index 898ef8c4f3bc..000000000000
--- a/pkgs/development/python-modules/ddgs/replace-primp.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/ddgs/base.py b/ddgs/base.py
-index 11111acc7a..b71ee337d9 100644
---- a/ddgs/base.py
-+++ b/ddgs/base.py
-@@ -9,7 +9,7 @@
- from lxml import html
- from lxml.etree import HTMLParser as LHTMLParser
- 
--from .http_client import HttpClient
-+from .http_client2 import HttpClient2 as HttpClient
- from .results import BooksResult, ImagesResult, NewsResult, TextResult, VideosResult
- 
- logger = logging.getLogger(__name__)
-diff --git a/ddgs/cli.py b/ddgs/cli.py
-index 36cf2f373c..7cf0b2f35d 100644
---- a/ddgs/cli.py
-+++ b/ddgs/cli.py
-@@ -9,11 +9,11 @@
- from urllib.parse import unquote
- 
- import click
--import primp
- 
- from . import __version__
- from .ddgs import DDGS
- from .utils import _expand_proxy_tb_alias
-+from .http_client2 import HttpClient2
- 
- logger = logging.getLogger(__name__)
- 
-@@ -103,7 +103,7 @@
- 
- def _download_file(url: str, dir_path: str, filename: str, proxy: str | None, *, verify: bool) -> None:
-     try:
--        resp = primp.Client(proxy=proxy, impersonate="random", impersonate_os="random", timeout=10, verify=verify).get(
-+        resp = HttpClient2(proxy=proxy, timeout=10, verify=verify).get(
-             url,
-         )
-         if resp.status_code == 200:
