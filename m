From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-render-docs: add support for tables in asciidoc
Date: Tue, 11 Aug 2026 21:17:32 +0000
Message-ID: <551636.patch.12f4eba20585@nixpkgs.nixlore.dev>
In-Reply-To: <551636@nixpkgs.nixlore.dev>
References: <551636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551636/commits/12f4eba20585854b04372a833930ecba42f6e62c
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
 .../src/nixos_render_docs/asciidoc.py         |  40 +++++++
 .../src/tests/test_asciidoc.py                | 112 ++++++++++++++++++
 2 files changed, 152 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/asciidoc.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/asciidoc.py
index dadcaa96b467..3539eb62bf33 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/asciidoc.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/asciidoc.py
@@ -56,12 +56,14 @@ class AsciiDocRenderer(Renderer):
     _parstack: list[Par]
     _list_stack: list[List]
     _attrspans: list[str]
+    _table_row_has_cell: bool
 
     def __init__(self, manpage_urls: Mapping[str, str]):
         super().__init__(manpage_urls)
         self._parstack = [ Par("\n\n", "====") ]
         self._list_stack = []
         self._attrspans = []
+        self._table_row_has_cell = False
 
     def _enter_block(self, is_list: bool) -> None:
         self._parstack.append(Par("\n+\n" if is_list else "\n\n", self._parstack[-1].block_delim + "="))
@@ -215,3 +217,41 @@ class AsciiDocRenderer(Renderer):
         return self._list_open(token, '.')
     def ordered_list_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
         return self._list_close()
+    def table_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        aligns = []
+        for j in range(i + 1, len(tokens)):
+            if tokens[j].type == 'thead_close':
+                break
+            elif tokens[j].type == 'th_open':
+                style = cast(str, tokens[j].attrs.get('style', 'left')).removeprefix('text-align:')
+                aligns.append({'left': '<', 'center': '^', 'right': '>'}[style])
+        cols = ",".join(aligns)
+        pbreak = self._break(True)
+        return f'{pbreak}[cols="{cols}",options="header"]\n|==='
+    def table_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "\n|===\n"
+    def thead_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def thead_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "\n"
+    def tr_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        self._table_row_has_cell = False
+        return "\n"
+    def tr_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def _table_cell_open(self) -> str:
+        sep = " " if self._table_row_has_cell else ""
+        self._table_row_has_cell = True
+        return f"{sep}| "
+    def th_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_open()
+    def th_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def tbody_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def tbody_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
+    def td_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return self._table_cell_open()
+    def td_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return ""
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
index 100604c8329b..61da638ae99d 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
@@ -1,4 +1,5 @@
 import nixos_render_docs as nrd
+import textwrap
 
 from sample_md import sample1
 
@@ -42,6 +43,117 @@ b
 f
 """
 
+def test_table_two_columns() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key | value |
+      |-----|-------|
+      | foo | bar   |
+    """)) == (
+        '\n\n'
+        '[cols="<,<",options="header"]\n'
+        '|===\n'
+        '| key | value\n'
+        '\n'
+        '| foo | bar\n'
+        '|===\n'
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
+        '\n\n'
+        '[cols="<,<,<",options="header"]\n'
+        '|===\n'
+        '| d | l | m\n'
+        '\n'
+        '| a | b | c\n'
+        '| x | y | z\n'
+        '|===\n'
+    )
+
+def test_table_single_column() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key |
+      |-----|
+      | foo |
+    """)) == (
+        '\n\n'
+        '[cols="<",options="header"]\n'
+        '|===\n'
+        '| key\n'
+        '\n'
+        '| foo\n'
+        '|===\n'
+    )
+
+def test_table_column_alignment() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | l | c | r |
+      |:--|:-:|--:|
+      | a | b | c |
+    """)) == (
+        '\n\n'
+        '[cols="<,^,>",options="header"]\n'
+        '|===\n'
+        '| l | c | r\n'
+        '\n'
+        '| a | b | c\n'
+        '|===\n'
+    )
+
+def test_table_empty_cell() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key |
+      |-----|
+      |     |
+    """)) == (
+        '\n\n'
+        '[cols="<",options="header"]\n'
+        '|===\n'
+        '| key\n'
+        '\n'
+        '| \n'
+        '|===\n'
+    )
+    assert c._render(textwrap.dedent("""
+      | a | b |
+      |---|---|
+      |   | x |
+    """)) == (
+        '\n\n'
+        '[cols="<,<",options="header"]\n'
+        '|===\n'
+        '| a | b\n'
+        '\n'
+        '|  | x\n'
+        '|===\n'
+    )
+
+def test_table_escapes_content() -> None:
+    c = Converter({})
+    assert c._render(textwrap.dedent("""
+      | key   | value        |
+      |-------|--------------|
+      | a-b   | *em* \\| `c` |
+    """)) == (
+        '\n\n'
+        '[cols="<,<",options="header"]\n'
+        '|===\n'
+        '| key | value\n'
+        '\n'
+        '| a-b | __em__ {vbar} ``c``\n'
+        '|===\n'
+    )
+
 def test_full() -> None:
     c = Converter({ 'man(1)': 'http://example.org' })
     assert c._render(sample1) == """\
