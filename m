From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyphen: Add more languages and variants
Date: Mon, 01 Jun 2026 08:29:56 +0000
Message-ID: <526661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526661
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, hyphenation data for certain languages and variants of languages specified in `dictionaries.xcu` were disregarded (for instance, even though the hyphenation data for `en_GB` is also used by upstream for `en_CA`, `en_CA` was excluded from the package). This results in significant deviations from upstream implementation.

I went through every `dictionaries.xcu` file I could find and looked for patterns resembling the following snippet:
```xml
<node oor:name="HyphDic_en-GB" oor:op="fuse">
    <prop oor:name="Locations" oor:type="oor:string-list">
        <value>%origin%/hyph_en_GB.dic</value>
    </prop>
    <prop oor:name="Format" oor:type="xs:string">
        <value>DICT_HYPH</value>
    </prop>
    <prop oor:name="Locales" oor:type="oor:string-list">
        <value>en-GB en-ZA en-NA en-ZW en-AU en-CA en-IE en-IN en-BZ en-BS en-GH en-JM en-MW en-NZ en-TT</value>
    </prop>
</node>
```
For each pattern I found, I created an entry and a symlink to the appropriate dictionary. Do note that this is my first time working with the Nix language (and nixpkgs). It is very possible that I have made some mistakes. Let me know if that is the case.

Oh and, I think I updated the package.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526661
base-commit: 3f9ae1a9c0fcc6436a77cbdd439b3e2e03adfc9e
