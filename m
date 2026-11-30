From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: don't apply other pages' redirects
Date: Mon, 30 Nov 2026 23:57:06 +0000
Message-ID: <595863.patch.6b3dafaf5690@nixpkgs.nixlore.dev>
In-Reply-To: <595863@nixpkgs.nixlore.dev>
References: <595863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595863/commits/6b3dafaf56904eeebad15d173cd8ef617171fed4
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the in-place mutation of the list, redirect scripts got appended
for each processed page, the last one ending up with all of them.
---
 .../src/nixos_render_docs/manual.py           |  2 +-
 .../src/tests/test_redirects.py               | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 673f7a7c9afd..ab8f857233dd 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -376,7 +376,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             redirects_name = f'{toc.target.path.split('.html')[0]}-redirects.js'
             with open(self._base_path / redirects_name, 'w') as file:
                 file.write(self._redirects.get_redirect_script(toc.target.path))
-            scripts.append(f'./{redirects_name}')
+            scripts = scripts + [f'./{redirects_name}']
 
         # Register a close handler
         # Without this the popover can still be closed by clicking outside of it
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
index 3726ecaace72..82d68b7b5338 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
@@ -1,11 +1,22 @@
 import json
 import unittest
+from html.parser import HTMLParser
 from pathlib import Path
 
 from nixos_render_docs.manual import HTMLConverter, HTMLParameters
 from nixos_render_docs.redirects import Redirects, RedirectsError
 
 
+class ScriptSources(HTMLParser):
+    def __init__(self) -> None:
+        super().__init__()
+        self.sources: list[str] = []
+
+    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
+        if tag == "script":
+            self.sources += [value for name, value in attrs if name == "src" and value is not None]
+
+
 class TestRedirects(unittest.TestCase):
     def setup_test(self, sources, raw_redirects):
         with open(Path(__file__).parent / 'index.md', 'w') as infile:
@@ -257,3 +268,16 @@ class TestRedirects(unittest.TestCase):
         client_redirects = md._redirects.get_client_redirects("foo.html")
         expected_redirects = {'old': 'bar.html#bar'}
         self.assertEqual(client_redirects, expected_redirects)
+
+    def test_each_page_loads_only_its_own_redirect_script(self) -> None:
+        md = self.setup_test(
+            sources={"foo.md": "# Foo {#foo}"},
+            raw_redirects={"foo": ["foo.html#foo"]},
+        )
+        self.run_test(md)
+
+        for page in ["index", "foo"]:
+            parser = ScriptSources()
+            parser.feed((Path(__file__).parent / f"{page}.html").read_text())
+            redirect_scripts = [src for src in parser.sources if src.endswith("-redirects.js")]
+            self.assertEqual(redirect_scripts, [f"./{page}-redirects.js"])
