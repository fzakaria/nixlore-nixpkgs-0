From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: don't parse inline footnotes in option docs
Date: Wed, 11 Nov 2026 16:19:49 +0000
Message-ID: <586794.patch.07ffbebf69dc@nixpkgs.nixlore.dev>
In-Reply-To: <586794@nixpkgs.nixlore.dev>
References: <586794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586794/commits/07ffbebf69dcf2ed71169853353f94653467be0e
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The footnote plugin parses inline footnotes (`^[...]`) by default, so a
bare `^[` closed by a `]` in an option description (e.g. a regex anchor
with a character class written out in prose) is parsed as an inline
footnote. Inline footnote tokens carry no label, so footnote id
generation crashes with

    KeyError: 'label'

before rendering even starts, failing the whole manual build. No option
description in nixos/ contains one today, so this is currently a latent
failure rather than a live one.

Option docs are not a meaningful place for inline footnotes: the manpage,
commonmark and asciidoc renderers reject footnote tokens outright, and
inline footnotes would crash the shared md.py parser before the HTML
renderer's footnote support is ever reached.

Disable the footnote_inline rule in the options converters so `^[` stays
literal text. Reference footnotes `[^x]` are unaffected, as they only
produce tokens together with a matching `[^x]:` definition, of which
none exist in nixos/ today. Add a regression test.

Assisted-by: OpenCode agent with GLM-5.3 (Zhipu AI)
Signed-off-by: lc <lc@lambda.lc>
---
 .../nixos-render-docs/src/nixos_render_docs/options.py |  9 +++++++++
 .../ni/nixos-render-docs/src/tests/test_options.py     | 10 ++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
index da99429044bf..be60c250eb00 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/options.py
@@ -41,6 +41,15 @@ class BaseConverter(Converter[md.TR], Generic[md.TR]):
         super().__init__()
         self._options = {}
         self._revision = revision
+        # Inline footnotes (`^[...]`) aren't supported by option docs: their
+        # tokens carry no label (crashing footnote id generation), and the
+        # manpage, commonmark and asciidoc renderers reject footnote tokens
+        # outright. Don't parse them so a bare `^[` (e.g. a regex anchor
+        # written out in prose) stays literal text. Reference footnotes
+        # `[^x]` are unaffected: they only produce tokens together with a
+        # matching `[^x]:` definition. ignoreInvalid tolerates versions
+        # that don't register this rule.
+        self._md.disable("footnote_inline", ignoreInvalid=True)
 
     def _sorted_options(self) -> list[tuple[str, RenderedOption]]:
         keys = list(self._options.keys())
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
index d33259587652..d653b6c19989 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_options.py
@@ -16,6 +16,16 @@ def test_option_headings() -> None:
         content='', markup='#', info='', meta={}, block=True, hidden=False
     )
 
+def test_option_no_inline_footnotes() -> None:
+    # a bare `^[` closed by a `]` (e.g. a regex anchor written out in
+    # prose) must stay literal text: the footnote plugin would parse it as
+    # an inline footnote, whose missing label crashes footnote id
+    # generation in md.py
+    c = nixos_render_docs.options.CommonMarkConverter({}, 'local')
+    assert c._render_description(
+        {"_type": "mdDoc", "text": "string matching the pattern ^[a-z]+$"}
+    ) == ['string matching the pattern ^\\[a-z]+$']
+
 def test_options_commonmark() -> None:
     c = nixos_render_docs.options.CommonMarkConverter({}, 'local')
     with Path('tests/sample_options_simple.json').open() as f:
