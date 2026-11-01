From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cacert: Split blocklist option into `caCertificateBlocklistFailOnNonMatching` and `caCertificateBlocklistIgnoreNonMatching`
Date: Sun, 01 Nov 2026 22:49:20 +0000
Message-ID: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #249080.

Removes the security-update-breaking naming footgun explained in https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-6563179501.

The two options can be combined at will, e.g. if for some reason you really like the build/update-breaking behaviour of `caCertificateBlocklistFailOnNonMatching`, e.g. because you want to distrust a CA that Mozilla won't remove from the list, and want to be protect against that one being renamed at Mozilla, you can use `caCertificateBlocklistFailOnNonMatching` for that _in addition_ with normal CA-security mitigations via `caCertificateBlocklistIgnoreNonMatching` that are sensible for most users.

## TODO

* [ ] This needs to be merged first:
  * https://github.com/nix-community/buildcatrust/pull/19
* [ ] Then the commit in here (`DO NOT MERGE WITHOUT UPDATE: cacert: add `blocklistIgnoreNonMatching`, `blocklistFailOnNonMatching`) needs to be amended, to include the update of `buildcatrust` in nixpkgs that has the new flags.

If the merge is done, anybody feel free to hijack this PR to put the new version in please, as i have time this weekend but probably not so much after.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581985
base-commit: b865e2d83f00c08f640064ab67ca17b20f0fc653
