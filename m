From: "parkuman" <parkuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/immich-public-proxy: add publicBaseUrl option
Date: Mon, 02 Nov 2026 22:58:29 +0000
Message-ID: <582449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582449
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an optional `services.immich-public-proxy.publicBaseUrl` setting that sets `PUBLIC_BASE_URL`, which IPP uses to build absolute URLs such as `og:image`. Unset (the default), IPP derives it from each request's host header, so serving one instance under multiple domains still works. The upload service takes its environment from the proxy unit, so it gets the variable too.

Also extends the NixOS test for the upload service, as suggested in [this review](https://github.com/NixOS/nixpkgs/pull/579003#discussion_r4373014472) (thanks Jaculabilis!)
- checks `publicBaseUrl` ends up in `og:image`
- boots with the upload service disabled and switches to a specialisation with it enabled, then checks it is up, gets `PUBLIC_BASE_URL`, and that an image uploaded through a share is added to the album

Closes #429753

## Testing

Running on my NAS (x86_64-linux) with `publicBaseUrl` set and `upload.enable = true`: both units get `PUBLIC_BASE_URL` and shared links work.

NixOS test: <passes on x86_64-linux / not run on my end, relying on CI>

## AI Use

Used Claude Sonnet 5.5 coding assistant with pi harness to walk me through this change. I tested it myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (thx Jaculabilis)
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582449
base-commit: 90100eaa0ab8f5c8e6b5f015a3a77dde84b8c5ac
