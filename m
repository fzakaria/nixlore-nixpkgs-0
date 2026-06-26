From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs/nixos-render-docs: add --header, and --no-navheader
Date: Fri, 26 Jun 2026 13:26:11 +0000
Message-ID: <535662.patch.9dfe7560d5e6@nixpkgs.nixlore.dev>
In-Reply-To: <535662@nixpkgs.nixlore.dev>
References: <535662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535662/commits/9dfe7560d5e6ae6a7aaaa9a991f71f048608626b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--header is a file pointing to an html fragment, when given injected as first child into <body>
--no-navheader turns of nrd's own header if desired for a more clean look, in case the header states duplicate information
---
 .../src/nixos_render_docs/manual.py           | 15 ++++++++--
 .../src/tests/test_html_header.py             | 30 +++++++++++++++++++
 2 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index a0b9beabc617..9177b0ad5202 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -265,6 +265,8 @@ class HTMLParameters(NamedTuple):
     sidebar_depth: int
     media_dir: Path
     sidebar_open: frozenset[str] = frozenset()
+    header: Path | None = None
+    no_navheader: bool = False
 
 class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
     _base_path: Path
@@ -344,7 +346,8 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
         if toc.next:
             next_link = f'<link rel="next" href="{toc.next.target.href()}" title="{toc.next.target.title}" />'
             next_a = f'<a accesskey="n" href="{toc.next.target.href()}">Next</a>'
-        if toc.prev or toc.parent or toc.next:
+        # nav_header is not disabled
+        if not self._html_params.no_navheader and (toc.prev or toc.parent or toc.next):
             nav_html = "\n".join([
                 '  <div class="navheader">',
                 '   <table width="100%" summary="Navigation header">',
@@ -381,6 +384,10 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
                 });
             });
         """
+        header_content = ""
+        if self._html_params.header:
+            with open(self._html_params.header) as header_file:
+                header_content = header_file.read()
 
         return "\n".join([
             '<?xml version="1.0" encoding="utf-8" standalone="no"?>',
@@ -406,6 +413,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             ('  <button type="button" class="toc-toggle" popovertarget="manual-toc"'
              ' popovertargetaction="toggle" aria-label="Toggle table of contents">'
              '☰</button>') if sidebar else "",
+            header_content,
             nav_html,
             f'  <nav id="manual-toc" class="toc-sidebar" popover="auto">{sidebar}</nav>' if sidebar else "",
             '  <main class="content">',
@@ -757,6 +765,9 @@ def _build_cli_html(p: argparse.ArgumentParser) -> None:
     p.add_argument('--chunk-toc-depth', nargs='?', action=_DeprecatedDepthFlag, default=None)
     p.add_argument('--section-toc-depth', nargs='?', action=_DeprecatedDepthFlag, default=None)
     # Positional
+    p.add_argument('--no-navheader', default=False, action='store_true')
+    p.add_argument('--header', type=Path,
+                   help='Inject any html fragment into the <body> as first child')
     p.add_argument('infile', type=Path)
     p.add_argument('outfile', type=Path)
 
@@ -774,7 +785,7 @@ def _run_cli_html(args: argparse.Namespace) -> None:
         md = HTMLConverter(
             args.revision,
             HTMLParameters(args.generator, args.stylesheet, args.script,
-                           args.sidebar_depth, args.media_dir, sidebar_open),
+                           args.sidebar_depth, args.media_dir, sidebar_open, args.header, args.no_navheader),
             json.load(manpage_urls), redirects)
         md.convert(args.infile, args.outfile)
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html_header.py
new file mode 100644
index 000000000000..7111959bea55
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
+    params = HTMLParameters("", [], [], 2, sidebar_open = [], media_dir=tmp_path, header = header)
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
