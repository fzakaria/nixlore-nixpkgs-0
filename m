From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-render-docs: add support for tables in commonmark
Date: Tue, 11 Aug 2026 21:17:31 +0000
Message-ID: <551636.patch.4fe3de6a9d80@nixpkgs.nixlore.dev>
In-Reply-To: <551636@nixpkgs.nixlore.dev>
References: <551636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551636/commits/4fe3de6a9d8040811c68b331a9a6375b20b15256
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caught by https://github.com/NixOS/nixpkgs/pull/509450
---
 .../src/nixos_render_docs/commonmark.py       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/commonmark.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/commonmark.py
index 05dc5b33a774..1df47d3f80ad 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/commonmark.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/commonmark.py
@@ -26,6 +26,7 @@ class CommonMarkRenderer(Renderer):
     _parstack: list[Par]
     _link_stack: list[str]
     _list_stack: list[List]
+    _table_header_count: int
 
     def __init__(self, manpage_urls: Mapping[str, str], admonition_style: AdmonitionStyle = AdmonitionStyle.PLAIN):
         super().__init__(manpage_urls)
@@ -228,3 +229,29 @@ class CommonMarkRenderer(Renderer):
         if title := cast(str, token.attrs.get('title', '')):
             title = ' "' + title.replace('"', '\\"') + '"'
         return f'![{token.content}]({token.attrs["src"]}{title})'
+    # Markdown tables aren't supported in base CommonMark,
+    # but raw HTML tables are for some inexplicable reason
+    def table_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "\n<table>\n"
+    def table_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</table>\n"
+    def thead_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "<thead>\n"
+    def thead_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</thead>\n"
+    def tr_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "<tr>\n"
+    def tr_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</tr>\n"
+    def th_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "<th>"
+    def th_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</th>\n"
+    def tbody_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "<tbody>\n"
+    def tbody_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</tbody>\n"
+    def td_open(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "<td>"
+    def td_close(self, token: Token, tokens: Sequence[Token], i: int) -> str:
+        return "</td>\n"
