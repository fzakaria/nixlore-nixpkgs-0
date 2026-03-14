From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: fails to load fonts
Date: Sat, 14 Mar 2026 15:35:18 +0000
Message-ID: <499854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499854
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Calibre fails to find fonts via fontconfig. Possibly due broken [find_library](https://github.com/kovidgoyal/calibre/blob/5092b85ae77a61622c6200884bd90564a9e11ec0/src/calibre/utils/fonts/scanner.py#L40), see: https://github.com/NixOS/nixpkgs/issues/7307

Calibre's font scanner caches just very few detected fonts: `~/.config/calibre/fonts/scanner_cache.json`

### Steps to reproduce
```bash
echo '<html><body>Hello, World!</body></html>' > test.html
# works
ebook-convert test.html test.epub --embed-font-family "Liberation Serif"
# broken
ebook-convert test.html test.epub --embed-font-family "DejaVu Serif"
```
### Expected behaviour

Calibre can use all installed fonts

### Screenshots

_No response_

### Relevant log output
```console
Conversion options changed from defaults:
  embed_font_family: 'DejaVu Serif'
1% Converting input to HTML...
InputFormatPlugin: HTML Input running
on /home/user/Downloads/test.html
Language not specified
Creator not specified
Building file list...
Normalizing filename cases
Rewriting HTML links
Forcing test.html into XHTML namespace
File test.html missing <head/> element
34% Running transforms on e-book...
Merging user specified metadata...
Detecting structure...
Auto generated TOC with 0 entries.
Flattening CSS and remapping font sizes...
Traceback (most recent call last):
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/utils/fonts/scanner.py", line 225, in fonts_for_family
    return self.font_family_map[icu_lower(family)]
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
KeyError: 'dejavu serif'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/ebooks/oeb/transforms/flatcss.py", line 230, in get_embed_font_info
    faces = font_scanner.fonts_for_family(family)
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/utils/fonts/scanner.py", line 227, in fonts_for_family
    raise NoFonts(f'No fonts found for the family: {family!r}')
calibre.utils.fonts.scanner.NoFonts: No fonts found for the family: 'DejaVu Serif'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/bin/.ebook-convert-wrapped", line 21, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/ebooks/conversion/cli.py", line 428, in main
    plumber.run()
    ~~~~~~~~~~~^^
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/ebooks/conversion/plumber.py", line 1226, in run
    flattener(self.oeb, self.opts)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/ebooks/oeb/transforms/flatcss.py", line 196, in __call__
    self.body_font_family, self.embed_font_rules = self.get_embed_font_info(
                                                   ~~~~~~~~~~~~~~~~~~~~~~~~^
            self.opts.embed_font_family)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2i2vc2xxc0crb7mi7adahqdy9dh06803-calibre-8.14.0/lib/calibre/calibre/ebooks/oeb/transforms/flatcss.py", line 234, in get_embed_font_info
    raise ValueError(msg)
ValueError: No embeddable fonts found for family: 'DejaVu Serif'
```
### Additional context

Workaround: Place or link a font file to [default_font_dirs](https://github.com/kovidgoyal/calibre/blob/5092b85ae77a61622c6200884bd90564a9e11ec0/src/calibre/utils/fonts/scanner.py#L26) like `/usr/share/fonts`.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.6561.1267bb4920d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/k7lxv12srafdbj7qwr89yhfwg0c7c1yq-nixos-25.11/nixos`

### Notify maintainers

@pSub

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499854
