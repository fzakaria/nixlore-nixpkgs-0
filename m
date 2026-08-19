From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] liquibase: fix license, rework update script
Date: Wed, 19 Aug 2026 23:28:10 +0000
Message-ID: <554516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554516
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Liquibase relicensed at 5.0.0 and we followed it across that boundary without anyone noticing, so nixpkgs has been advertising Apache-2.0 for a source-available product since 2025-10:

| tag | `LICENSE.txt` |
|---|---|
| v4.33.0 | Apache License 2.0 |
| v5.0.0 | SOFTWARE LICENSE SUBSCRIPTION AND SUPPORT AGREEMENT |
| v5.0.3 (what we package) | Functional Source License 1.1, ALv2 Future License |

The 5.x line arrived in #448899. GitHub reports the repository as `NOASSERTION`, and the tarball we install ships the FSL as its own `LICENSE.txt`.

### What this means for users

The FSL is permissive about *use* — internal use, commercial use, and professional services you provide to a licensee are all named permitted purposes — and forbids only "Competing Use", i.e. offering substantially similar functionality to others in a commercial product or service. Each release also carries an irrevocable grant to Apache-2.0 on its second anniversary, so 5.0.3 becomes ALv2 in May 2028.

But a field-of-use restriction is not free by our definition, hence `fsl11Asl20` rather than `asl20`. **liquibase therefore becomes unfree and needs `allowUnfree`.** It remains `redistributable`, so binaries can still be substituted, and nothing in `pkgs/` or `nixos/` depends on liquibase, so no other package or test is affected.

### Also in this PR

The `gitUpdater` is replaced with `nix-update-script { extraArgs = [ "--use-github-releases" ]; }`. Liquibase's tags cannot be walked reliably: there is a bogus `10.10.10`, release candidates that the `-beta` ignore pattern never matched, and right now a `v5.0.4` tag with no release behind it — which the old updater would have bumped to, breaking the fetch on a tarball that does not exist. The release listing has none of those problems; `github-copilot-cli` and `powertop-macos` fetch their release tarballs the same way.

The `ignoredVersions` entry for 5.0.0 disappears along with the `gitUpdater`, but the concern it encoded does not: keeping us on the Apache-2.0 line is what the licence commit now expresses properly, rather than as a version blacklist.

Plus a `passthru.tests.version`, and myself added as a maintainer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Automation disclosure: this change was prepared with assistance from Claude Code. The commits carry `Assisted-by:` trailers naming the model used for each (Claude Fable 5 and Claude Opus 5), and this summary was drafted with Claude Opus 5. All changes were reviewed, built and manually tested by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/554516
base-commit: 0b08c37d08a17222243a2837ef3b4e5c294cb6b0
