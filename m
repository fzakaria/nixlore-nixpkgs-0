From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-render-docs: don't parse inline footnotes in option docs
Date: Wed, 11 Nov 2026 16:19:48 +0000
Message-ID: <586794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586794
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The footnote plugin (mdit-py-plugins) parses inline footnotes (`^[...]`)
by default, so a bare `^[` closed by a `]` in an option description —
e.g. a regex anchor with a character class (`^[a-z]+$`) written out in
prose — is parsed as an inline footnote. Inline footnote tokens carry no
label, so the footnote id generation in `md.py` crashes before rendering
even starts:

```
KeyError: 'label'

The above exception was the direct cause of the following exception:

Exception: Failed to render option services.foo.bar
```

Any option description containing such a `^[...]` therefore fails the
entire manual options build, in every output format. No description in
`nixos/` contains one today, so this is currently a latent failure — the
next module author writing a regex anchor into prose without a code span
hits it.

This disables the `footnote_inline` rule in the options converters so
`^[` stays literal text:

- reference footnotes `[^x]` are unaffected: they only produce tokens
  together with a matching `[^x]:` definition, of which none exist in
  `nixos/` today;
- the manpage, commonmark and asciidoc renderers already reject all
  footnote tokens in option docs; the HTML renderer implements footnote
  rendering, but inline footnotes would crash the shared `md.py` parser
  before the HTML renderer's footnote support is ever reached — so no
  output format ever supported them and none loses
  functionality;
- manual chapter rendering keeps footnote support, but shares the same
  `md.py` parser and would hit the same crash on `^[`; this PR only
  fixes the options path, whose input comes from many module authors;
- `ignoreInvalid=True` tolerates mdit-py-plugins versions that don't
  register this rule at all.

Minimal reproducer on current master:

```python
from nixos_render_docs import options
c = options.CommonMarkConverter(manpage_urls={}, revision="master")
c.add_options({"services.foo.bar": {
    "declarations": ["nixos/modules/foo.nix"],
    "default": {"_type": "literalExpression", "text": "{}"},
    "description": {"_type": "mdDoc", "text": "string matching the pattern ^[a-z]+$"},
    "example": {"_type": "literalExpression", "text": "foo"},
    "loc": ["services", "foo", "bar"],
    "readOnly": False,
    "type": "string",
}})
# raises Exception: Failed to render option services.foo.bar
# (caused by KeyError: 'label')
```

**Testing:** the package's in-tree test suite passes (133 tests; python
3.14, markdown-it-py 4.3.0, mdit-py-plugins 0.6.1), including a new
regression test (`test_option_no_inline_footnotes`) that fails on master
with `KeyError: 'label'` and passes with this change.

**AI disclosure:** the code change, test, and this description were
drafted with assistance from an OpenCode agent (GLM-5.3, Zhipu AI) and
reviewed by the submitter. The crash was reproduced and the fix verified
against nixpkgs master (9adf8c343f0b) with mdit-py-plugins 0.6.1 before
submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests#readme
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests#readme
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test#readme

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586794
base-commit: 0973f30150f8c959aaf7222c5f9d30b93c92c2c8
