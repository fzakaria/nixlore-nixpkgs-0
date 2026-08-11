From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-render-docs: add support for tables in manpages
Date: Tue, 11 Aug 2026 21:17:30 +0000
Message-ID: <551636.patch.cf01c1dc6582@nixpkgs.nixlore.dev>
In-Reply-To: <551636@nixpkgs.nixlore.dev>
References: <551636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551636/commits/cf01c1dc6582d33c4fa9372822c78728bf777865
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by https://github.com/NixOS/nixpkgs/pull/509450

As per the automation/AI policy, the changes were checked with the tests that the LLM
added itself, as well as the final human-written commit in this PR which adds a table
to the sample document and checks that all of the renderers output it correctly.

Assisted-by: Claude:claude-sonnet-5
---
 .../src/nixos_render_docs/manpage.py          |  61 ++++++++
 .../src/nixos_render_docs/options.py          |   2 +-
 .../src/tests/test_manpage.py                 | 134 ++++++++++++++++++
 .../src/tests/test_options.py                 |   5 +
 4 files changed, 201 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manpage.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manpage.py
index a3d6e791cabd..e6d9e347b7b3 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manpage.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manpage.py
@@ -85,6 +85,9 @@ class ManpageRenderer(Renderer):
     _do_parbreak_stack: list[bool]
     _list_stack: list[List]
     _font_stack: list[str]
+    _in_table_cell: bool
+    _table_cell_content: Optional[str]
+    _table_row_cells: list[str]
 
     def __init__(self, manpage_urls: Mapping[str, str], href_targets: dict[str, str]):
         super().__init__(manpage_urls)
@@ -93,12 +96,22 @@ class ManpageRenderer(Renderer):
         self._do_parbreak_stack = []
         self._list_stack = []
         self._font_stack = []
+        self._in_table_cell = False
+        self._table_cell_content = None
+        self._table_row_cells = []
 
     def _join_block(self, ls: Iterable[str]) -> str:
         return "\n".join([ l for l in ls if len(l) ])
     def _join_inline(self, ls: Iterable[str]) -> str:
         return _normalize_space(super()._join_inline(ls))
 
+    def renderInline(self, tokens: Sequence[Token]) -> str:
+        result = super().renderInline(tokens)
+        if self._in_table_cell:
+            self._table_cell_content = result
+            return ""
+        return result
+
     def _enter_block(self) -> None:
         self._do_parbreak_stack.append(False)
     def _leave_block(self) -> None:
@@ -286,3 +299,51 @@ class ManpageRenderer(Renderer):
     def ordered_list_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         self._list_stack.pop()
         return ""
+    def table_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        aligns = []
+        for j in range(i + 1, len(tokens)):
+            if tokens[j].type == 'thead_close':
+                break
+            elif tokens[j].type == 'th_open':
+                style = cast(str, tokens[j].attrs.get('style', 'left')).removeprefix('text-align:')
+                aligns.append({'left': 'l', 'center': 'c', 'right': 'r'}[style])
+        header_spec = " ".join(f"{a}b" for a in aligns)
+        body_spec = " ".join(aligns)
+        return (
+            ".RS 4\n"
+            ".TS\n"
+            "allbox;\n"
+            f"{header_spec}\n"
+            f"{body_spec} ."
+        )
+    def table_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ".TE\n.RE"
+    def thead_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def thead_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def tbody_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def tbody_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def tr_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        self._table_row_cells = []
+        return ""
+    def tr_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "\t".join(self._table_row_cells) or "\\&"
+    def _table_cell_open(self) -> str:
+        self._in_table_cell = True
+        self._table_cell_content = None
+        return ""
+    def _table_cell_close(self) -> str:
+        self._in_table_cell = False
+        self._table_row_cells.append(self._table_cell_content or "")
+        return ""
+    def th_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_open()
+    def th_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_close()
+    def td_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_open()
+    def td_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_close()
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
index da99429044bf..f57d8693ec2a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
@@ -255,7 +255,7 @@ class ManpageConverter(BaseConverter[OptionsManpageRenderer]):
         return []
 
     def finalize(self) -> str:
-        result = []
+        result = ["'\\\" t"]
 
         if self._header is not None:
             result += self._header
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
index c843991dd47e..9be337362128 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
@@ -1,4 +1,5 @@
 import nixos_render_docs as nrd
+import textwrap
 
 from sample_md import sample1
 
@@ -36,6 +37,139 @@ def test_dedup_links() -> None:
     assert c._render("[a](link) [b](link)") == "\\fBa\\fR[1]\\fR \\fBb\\fR[1]\\fR"
     assert c._renderer.link_footnotes == ['link']
 
+def test_table_two_columns() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key | value |
+      |-----|-------|
+      | foo | bar   |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb lb\n"
+        "l l .\n"
+        "key\tvalue\n"
+        "foo\tbar\n"
+        ".TE\n"
+        ".RE"
+    )
+
+def test_table_many_columns() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | d | l | m |
+      |---|---|---|
+      | a | b | c |
+      | x | y | z |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb lb lb\n"
+        "l l l .\n"
+        "d\tl\tm\n"
+        "a\tb\tc\n"
+        "x\ty\tz\n"
+        ".TE\n"
+        ".RE"
+    )
+
+def test_table_single_column() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key |
+      |-----|
+      | foo |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb\n"
+        "l .\n"
+        "key\n"
+        "foo\n"
+        ".TE\n"
+        ".RE"
+    )
+
+def test_table_column_alignment() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | l | c | r |
+      |:--|:-:|--:|
+      | a | b | c |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb cb rb\n"
+        "l c r .\n"
+        "l\tc\tr\n"
+        "a\tb\tc\n"
+        ".TE\n"
+        ".RE"
+    )
+
+def test_table_header_shown() -> None:
+    c = Converter({})
+    assert "HEADER" in c._render(textwrap.dedent("""
+      | HEADER |
+      |--------|
+      | body   |
+    """))
+
+def test_table_empty_cell() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key |
+      |-----|
+      |     |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb\n"
+        "l .\n"
+        "key\n"
+        "\\&\n"
+        ".TE\n"
+        ".RE"
+    )
+    assert c._render(textwrap.dedent("""
+      | a | b |
+      |---|---|
+      |   | x |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb lb\n"
+        "l l .\n"
+        "a\tb\n"
+        "\tx\n"
+        ".TE\n"
+        ".RE"
+    )
+
+def test_table_escapes_content() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key   | value    |
+      |-------|----------|
+      | a-b   | *em* `c` |
+    """)) == (
+        ".RS 4\n"
+        ".TS\n"
+        "allbox;\n"
+        "lb lb\n"
+        "l l .\n"
+        "key\tvalue\n"
+        "a\\-b\t\\fIem\\fR \\fR\\(oqc\\(cq\\fP\n"
+        ".TE\n"
+        ".RE"
+    )
+
 def test_full() -> None:
     c = Converter({ 'man(1)': 'http://example.org' })
     assert c._render(sample1) == """\
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
index d33259587652..def3cd8f8fb1 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
@@ -16,6 +16,11 @@ def test_option_headings() -> None:
         content='', markup='#', info='', meta={}, block=True, hidden=False
     )
 
+def test_options_manpage_tbl_cookie() -> None:
+    c = nixos_render_docs.options.ManpageConverter('local', None, None)
+    c.add_options({})
+    assert c.finalize().startswith('\'\\" t\n')
+
 def test_options_commonmark() -> None:
     c = nixos_render_docs.options.CommonMarkConverter({}, 'local')
     with Path('tests/sample_options_simple.json').open() as f:
