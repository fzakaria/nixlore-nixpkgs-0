From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/nixos-render-docs: add --header, and --no-navheader
Date: Mon, 29 Jun 2026 13:45:25 +0000
Message-ID: <536662.patch.9341fddf1995@nixpkgs.nixlore.dev>
In-Reply-To: <536662@nixpkgs.nixlore.dev>
References: <536662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536662/commits/9341fddf19952073a0bce955b5bef23b0b9ff8e5
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--header is a file pointing to an html fragment, when given injected as first child into <body>
--no-navheader turns of nrd's own header if desired for a more clean look, in case the header states duplicate information
---
 .../src/nixos_render_docs/manual.py           | 30 +++++++++++++++----
 .../src/tests/test_html_header.py             | 30 +++++++++++++++++++
 2 files changed, 55 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 9208148c594b..ccf27c85a98d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -4,21 +4,29 @@ import html
 import json
 import re
 import xml.sax.saxutils as xml
-
 from abc import abstractmethod
 from collections.abc import Mapping, Sequence
 from pathlib import Path
-from typing import Any, Callable, cast, ClassVar, Generic, get_args, NamedTuple
+from typing import Any, Callable, ClassVar, Generic, NamedTuple, cast, get_args
 
 from markdown_it.token import Token
 
 from . import md, options
 from .html import HTMLRenderer, UnresolvedXrefError
-from .manual_structure import check_structure, FragmentType, is_include, make_xml_id, TocEntry, TocEntryType, XrefTarget
+from .manual_structure import (
+    FragmentType,
+    TocEntry,
+    TocEntryType,
+    XrefTarget,
+    check_structure,
+    is_include,
+    make_xml_id,
+)
 from .md import Converter, Renderer
 from .redirects import Redirects
 from .src_error import SrcError
 
+
 class BaseConverter(Converter[md.TR], Generic[md.TR]):
     # per-converter configuration for ns:arg=value arguments to include blocks, following
     # the include type. html converters need something like this to support chunking, or
@@ -260,6 +268,8 @@ class HTMLParameters(NamedTuple):
     chunk_toc_depth: int
     section_toc_depth: int
     media_dir: Path
+    header: Path | None = None
+    no_navheader: bool = False
 
 class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
     _base_path: Path
@@ -340,7 +350,8 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         if toc.next:
             next_link = f'<link rel="next" href="{toc.next.target.href()}" title="{toc.next.target.title}" />'
             next_a = f'<a accesskey="n" href="{toc.next.target.href()}">Next</a>'
-        if toc.prev or toc.parent or toc.next:
+        # nav_header is not disabled
+        if not self._html_params.no_navheader and (toc.prev or toc.parent or toc.next):
             nav_html = "\n".join([
                 '  <div class="navheader">',
                 '   <table width="100%" summary="Navigation header">',
@@ -364,6 +375,11 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 file.write(self._redirects.get_redirect_script(toc.target.path))
             scripts.append(f'./{redirects_name}')
 
+        header_content = ""
+        if self._html_params.header:
+            with open(self._html_params.header) as header_file:
+                header_content = header_file.read()
+
         return "\n".join([
             '<?xml version="1.0" encoding="utf-8" standalone="no"?>',
             '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"',
@@ -382,6 +398,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             f' {up_link}{prev_link}{next_link}',
             ' </head>',
             ' <body>',
+            header_content,
             nav_html,
             f'  <nav class="toc-sidebar">{sidebar}</nav>' if sidebar else "",
             '  <main class="content">',
@@ -766,6 +783,9 @@ def _build_cli_html(p: argparse.ArgumentParser) -> None:
     p.add_argument('--section-toc-depth', default=0, type=int)
     p.add_argument('--media-dir', default="media", type=Path)
     p.add_argument('--redirects', type=Path)
+    p.add_argument('--no-navheader', default=False, action='store_true')
+    p.add_argument('--header', type=Path,
+                   help='Inject any html fragment into the <body> as first child')
     p.add_argument('infile', type=Path)
     p.add_argument('outfile', type=Path)
 
@@ -779,7 +799,7 @@ def _run_cli_html(args: argparse.Namespace) -> None:
         md = HTMLConverter(
             args.revision,
             HTMLParameters(args.generator, args.stylesheet, args.script, args.toc_depth,
-                           args.chunk_toc_depth, args.section_toc_depth, args.media_dir),
+                           args.chunk_toc_depth, args.section_toc_depth, args.media_dir, args.header, args.no_navheader),
             json.load(manpage_urls), redirects)
         md.convert(args.infile, args.outfile)
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py
new file mode 100644
index 000000000000..575b37fcdd96
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py
@@ -0,0 +1,30 @@
+from pathlib import Path
+
+import pytest
+from nixos_render_docs.manual import HTMLConverter, HTMLParameters
+
+SAMPLE_BOOK = "# Title {#book-title}\n## Subtitle\n"
+
+def render(tmp_path: Path, header: Path | None) -> str:
+    infile = tmp_path / "index.md"
+    infile.write_text(SAMPLE_BOOK)
+    outfile = tmp_path / "index.html"
+    params = HTMLParameters("", [], [], 2, 2, 2, tmp_path, header)
+    HTMLConverter("1.0.0", params, {}).convert(infile, outfile)
+    return outfile.read_text()
+
+
+def test_html_header_injected_at_start_of_body(tmp_path: Path) -> None:
+    fragment = '<header class="corp-nav">corporate navigation</header>'
+    header = tmp_path / "header.html"
+    header.write_text(fragment)
+
+    out = render(tmp_path, header)
+    assert fragment in out
+    # verify markers appear in this order
+    assert out.index(" <body>") < out.index(fragment) < out.index('<main class="content">')
+
+
+def test_html_header_absent_when_not_given(tmp_path: Path) -> None:
+    out = render(tmp_path, None)
+    assert "corp-nav" not in out
