From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/nixos-render-docs: add xhtml unit test
Date: Tue, 04 Aug 2026 08:24:18 +0000
Message-ID: <549056.patch.8a4722a42c59@nixpkgs.nixlore.dev>
In-Reply-To: <549056@nixpkgs.nixlore.dev>
References: <549056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549056/commits/8a4722a42c59d273f39ee354fa92c1c121df7f5d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/manual.py           |  2 +
 .../src/tests/test_manual.py                  | 47 +++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index c6c2e087cd0d..3f61608d60fa 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -387,6 +387,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             //]]>
         """
         intersection_observer_js = """
+//<![CDATA[
 function createObserver() {
   const content = document.querySelector(".content");
   const headings = content.querySelectorAll("h1, h2, h3, h4, h5, h6");
@@ -442,6 +443,7 @@ function createObserver() {
 }
 
 document.addEventListener("DOMContentLoaded", createObserver);
+//]]>
         """
 
         header_content = ""
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
index 14f7024ce186..45bce4cb6e78 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
@@ -1,8 +1,28 @@
+import xml.parsers.expat as expat
+from html.entities import name2codepoint
 from pathlib import Path
 
 from nixos_render_docs.manual import HTMLConverter, HTMLParameters
 
 
+def _parse_xhtml(text: str) -> None:
+    parser = expat.ParserCreate()
+    # Use offline html entity definitions
+    # and enble to use them (XML_PARAM_ENTITY_PARSING_ALWAYS)
+    parser.UseForeignDTD(True)
+    parser.SetParamEntityParsing(expat.XML_PARAM_ENTITY_PARSING_ALWAYS)
+
+    def external_entity_ref(context: str | None, base: str | None,
+                            system_id: str | None, public_id: str | None) -> int:
+        sub = parser.ExternalEntityParserCreate(context)
+        sub.Parse("".join(f'<!ENTITY {name} "&#{cp};">'
+                          for name, cp in name2codepoint.items()), True)
+        return 1
+
+    parser.ExternalEntityRefHandler = external_entity_ref
+    parser.Parse(text, True)
+
+
 def _build(tmp_path: Path, sidebar_depth: int = 2, sidebar_open: frozenset[str] = frozenset()) -> str:
     (tmp_path / "part.md").write_text(
         "# Build helpers {#part-builders}\n\n" # -> h2
@@ -122,3 +142,30 @@ def test_chunked_pages_carry_the_sidebar(tmp_path: Path) -> None:
     assert '<h4 id="sub-a" class="title"' in chunk
     assert chunk.count("<h1") <= 1
     assert "Table of Contents" not in chunk
+
+
+def test_output_is_well_formed_xhtml(tmp_path: Path) -> None:
+    (tmp_path / "chapter.md").write_text(
+        "# Fixed-point arguments {#chap-fpa}\n\n"
+        "Intro.\n\n"
+        "## First section {#sec-first}\n\n"
+        "Body.\n"
+    )
+    (tmp_path / "index.md").write_text(
+        "# Test manual {#book-test}\n\n"
+        "## Version 1\n\n"
+        "```{=include=} chapters html:into-file=//chapter.html\nchapter.md\n```\n"
+    )
+    out = tmp_path / "out"
+    out.mkdir(exist_ok=True)
+    conv = HTMLConverter(
+        "1.0.0",
+        HTMLParameters("test-gen", [], [], 3, Path("media")),
+        {},
+    )
+    conv.convert(tmp_path / "index.md", out / "index.html")
+    pages = sorted(out.glob("*.html"))
+    # Test that pages produced orderly with into-file
+    assert {p.name for p in pages} == {"index.html", "chapter.html"}
+    for page in pages:
+        _parse_xhtml(page.read_text())
