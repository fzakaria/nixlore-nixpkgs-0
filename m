From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.5 -> 3.13.6
Date: Fri, 08 Aug 2025 12:38:24 +0000
Message-ID: <431722.c3167747712@nixpkgs.nixlore.dev>
In-Reply-To: <431722@nixpkgs.nixlore.dev>
References: <431722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431722#issuecomment-3167747712
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 838a7bde50103c2622d47099863005ecf8527b82 `python313: 3.13.5 -> 3.13.6` broke `python3Packages.markdown` in` staging` as:
```
$ nix build --no-link github:NixOS/nixpkgs/staging#python3Packages.markdown -L
...
python3.13-markdown> FAIL: test_unclosed_comment_ (tests.test_syntax.extensions.test_md_in_html.TestDefaultwMdInHTML.test_unclosed_comment_)
python3.13-markdown> ----------------------------------------------------------------------
python3.13-markdown> Traceback (most recent call last):
python3.13-markdown>   File "/build/source/tests/test_syntax/blocks/test_html_blocks.py", line 1022, in test_unclosed_comment_
python3.13-markdown>     self.assertMarkdownRenders(
python3.13-markdown>     ~~~~~~~~~~~~~~~~~~~~~~~~~~^
python3.13-markdown>         self.dedent(
python3.13-markdown>         ^^^^^^^^^^^^
python3.13-markdown>     ...<11 lines>...
python3.13-markdown>         )
python3.13-markdown>         ^
python3.13-markdown>     )
python3.13-markdown>     ^
python3.13-markdown>   File "/build/source/markdown/test_tools.py", line 77, in assertMarkdownRenders
python3.13-markdown>     self.assertMultiLineEqual(output, expected)
python3.13-markdown>     ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
python3.13-markdown> AssertionError: '<!-- unclosed comment\n\n*not* a comment\n\n-->' != '<p>&lt;!-- unclosed comment</p>\n<p><em>not</em> a comment</p>'
python3.13-markdown> - <!-- unclosed comment
python3.13-markdown> + <p>&lt;!-- unclosed comment</p>
python3.13-markdown> ?  ++++++                    ++++
python3.13-markdown> + <p><em>not</em> a comment</p>
python3.13-markdown> -
python3.13-markdown> - *not* a comment
python3.13-markdown> -
python3.13-markdown> - -->
python3.13-markdown>
python3.13-markdown>
python3.13-markdown> ----------------------------------------------------------------------
python3.13-markdown> Ran 1048 tests in 1.288s
python3.13-markdown>
python3.13-markdown> FAILED (failures=8, skipped=51)
```
