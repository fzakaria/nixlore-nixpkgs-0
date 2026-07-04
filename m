From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sat, 04 Jul 2026 21:48:21 +0000
Message-ID: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

Improve support in nixos-render-docs (nrd) for different markdown "admonition" (aka "admonishment" or "alert") formats.

nrd already parses pandoc-style fenced-div admonitions into a common internal admonition token representation. The first commit extends the parser to also recognise [GitHub-Flavoured Markdown (GFM) alerts](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#alerts), so both styles produce the same internal tokens.

The next two commits introduce a `--admonition-style` CLI flag to the `commonmark` renderer, following the precedent of the existing `--anchor-style` option.
This option has three modes:
- `plain`: (existing behaviour; new default) render admonition as plain markdown,
  prefixed with (e.g.) `**Note:**` or `**Warning:**`.
- `gfm`: render admonitions as GFM-alerts,
  e.g. `> [!Note]`
- `pandoc`: render admonitions as pandoc-style annotated fenced-div, as used currently in NixOS docs.
  e.g. `::: {.warning}`

### Motivation

Several downstream projects, including [flake-parts], [Home Manager], and [Nixvim], consume nrd's CommonMark output with static site generators such as mdBook. These generators often support markdown extensions beyond CommonMark; for example, mdBook supports GFM alerts.

[flake-parts]: https://github.com/hercules-ci/flake-parts-website
[Home Manager]: https://github.com/nix-community/home-manager/blob/b885baad531fa3d3beae2ba9a0712d22974d8016/docs/mdbook/render-options.py#L86-L88
[Nixvim]: https://github.com/nix-community/nixvim

Nixvim has maintained nrd GFM-support patches for ~2 years, which other projects can benefit from by upstreaming to Nixpkgs.

This also gives NixOS and Nixpkgs the option of adopting GFM alert syntax in the future if desired. Whether that policy should change is intentionally out-of-scope for this PR.

### Prior discussion

- https://github.com/NixOS/nixpkgs/pull/370352#discussion_r1901254774
- Nixvim's extension to nixos-render-docs
  - https://github.com/nix-community/nixvim/issues/2217

### Tests

- Added or updated several unit and integration tests
  - A LLM was used to identify coverage gaps and draft some of the tests.
  - Very little LLM code made it into the final diff, due to manual iteration.

- Manually tested the CLI end-to-end with:
  ````shell
  $ echo '{
      "_module.args": {
        "declarations": [
          {
            "name": "<nixpkgs/lib/modules.nix>",
            "url": "https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix"
          }
        ],
        "default": {
          "_type": "literalExpression",
          "text": "{ }"
        },
        "description": "blah blah\\n> [!note]\\n> note\\n",
        "loc": [
          "_module",
          "args"
        ],
        "readOnly": false,
        "type": "lazy attribute set of raw value"
      }
    }' > options.json

  $ nix-build -A nixos-render-docs
  /nix/store/ml0cyhs7qgdndi2in53jzq7hi65gbjd5-nixos-render-docs-0.0

  $ result/bin/nixos-render-docs options commonmark \
    --admonition-style pandoc \
    --revision master --manpage-urls doc/manpage-urls.json \
    options.json options.md
  ````
  Produced:
  ````md
  ## _module\.args

  blah blah

  ::: {.note}

  note

  :::



  *Type:*
  lazy attribute set of raw value



  *Default:*

  ```nix
  { }
  ```

  *Declared by:*
   - [\<nixpkgs/lib/modules\.nix>](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix)


  ````

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].
  - I used an LLM to help review the patch series and iterate on fixes and improvements, primarily around the markdown-it token decorator.
  - Some test cases were drafted by an LLM, and then improved manually.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538502
base-commit: 0f5011c76e30b6acbdbbf3659e324dd0b8460716
