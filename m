From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-pijul: fixup invalid JSON
Date: Mon, 24 Nov 2025 13:52:09 +0000
Message-ID: <464584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464584
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

accidentally doubly-quoted string output on change + state

Just like: https://github.com/NixOS/nixpkgs/pull/460691

Splitting just the JSON part out of <https://github.com/NixOS/nixpkgs/pull/462758> in hopes of getting a review with a smaller merge request

Note how this can now successfully pipe to `jq`:
```sh-session
$ nix-build -A nix-prefetch-pijul
/nix/store/fm6rlg3qwjdglssli3db331rb26ir0j9-nix-prefetch-pijul
$ result/bin/nix-prefetch-pijul --state DUWNJEAZCSSE6FIKUMGWKXZKDNIQABT5KUCPFQ573RRNL7453N4QC https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering | jq --tab
Repository created at /tmp/pijul-clone-tmp-N19gODIC/fetchpijul
Downloading changes  [==================================================] 2/2 [00:00:01]
Applying changes     [==================================================] 2/2 [00:00:01]
Downloading changes  [                                                  ] 0/2 [00:00:00]
Downloading changes  [==================================================] 2/2 [00:00:00]                                                                   Completing changes... done!
{
	"remote": "https://nest.pijul.com/toastal/test-lightweight-markup-language-rendering",
	"channel": "main",
	"state": "DUWNJEAZCSSE6FIKUMGWKXZKDNIQABT5KUCPFQ573RRNL7453N4QC",
	"path": "/nix/store/bb4sw61908njg0p65npd8r67zb0fg5ds-fetchpijul",
	"sha256": "07zclwdkl0bz1bk91rd5nfqqyz42kkr4q60hx0zcx37p3dnn2r2v",
	"hash": "sha256-W2RhbRv3jM4+6BAYTPKcgnyPsbOl5ZDmCn8BOhun7B8="
}
```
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464584
base-commit: 6cb5a5a609af92e56890314ee2f7f8de69c3a6d9
