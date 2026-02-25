From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-render-docs: remove AnchorJS dependency
Date: Wed, 25 Feb 2026 20:47:49 +0000
Message-ID: <494150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494150
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While investigating why Firefox performs poorly while loading the nixpkgs manual, I found that AnchorJS is a major culprit because it inserts HTML during runtime next to every single heading in the document in order to generate anchor links.

Instead, we can simply generate those anchor links ourselves in nixos-render-docs. In my testing, this makes opening the manual much quicker.

Please help bikeshedding the generated HTML, especially regarding which symbol/emoji to use to symbolize anchor links. ~~The current anchor symbol is provided by AnchorJS somehow, I could also try extracting the exact current symbol to have a visually identical symbol in the end.~~
Edit: I've now added some CSS that should exactly replicate what AnchorJS would generate.
There are some alternatives for anchor styling that wouldn't rely on the custom unicode character, e.g.:
```css
a.anchor-link {
  vertical-align: middle;
  font-size: 50%;

  /* link emoji (needs appropriate emoji-capable font) */
  content: '&#x1F517;';
  font-family: 'Noto Emoji';

  /* HTML paragraph symbol */
  content: '&para;';
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494150
base-commit: 1ff04dd8c1544c0c64b7a7e03e879158d2175a8d
