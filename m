From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager-sstp: fix CVE-2026-91838, drop knownVulnerabilities
Date: Mon, 19 Oct 2026 09:44:13 +0000
Message-ID: <575922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575922
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-91838 in `networkmanager-sstp` with the upstream fix from [GNOME/network-manager-sstp!60](https://gitlab.gnome.org/GNOME/network-manager-sstp/-/merge_requests/60), fetched by commit hash, so the `knownVulnerabilities` marker can be removed. The fix is not merged upstream yet.

This replaces the local patch this PR carried before. Three parts of the local patch are not in the upstream fix and are dropped here: rejecting a gateway that starts with `-`, passing the proxy URL to `sstpc` through `http_proxy` (upstream keeps `--proxy` and quotes the URL), and not building a malformed proxy URL when a password is set without a user.

Tested on x86_64-linux (Nix on Ubuntu/WSL): `nix-build -A networkmanager-sstp` builds with the patch applied. I did not repeat the earlier run of `nm-sstp-service` with a hostile profile against the upstream patch.

Disclosure: this description and the package change were drafted with LLM assistance (Claude, via Claude Code). The build was run locally by me and I'm accountable for the claims in it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575922
base-commit: dab2ff97572741985ab6e95f6384f300dfc5e82b
