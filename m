From: "parkuman" <parkuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] immich-public-proxy: 3.4.0 -> 4.1.2
Date: Sun, 25 Oct 2026 22:29:57 +0000
Message-ID: <579003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003
X-GitHub-Login: parkuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `immich-public-proxy` from 3.4.0 to 4.1.2 and adds the optional (new and cool!) upload service to the NixOS module.

- Changelog: https://github.com/alangrainger/immich-public-proxy/releases/tag/v4.1.2 (4.0 adds visitor uploads; 4.1.2 bumps Node for CVE-2026-111497)
- Upgrade notes: https://docs.ipp.nz/upgrading#upgrading-to-4-0

## Package changes

IPP is now an npm workspace with a single
`package-lock.json` at the repo root, so the old `sourceRoot` and
the `postPatch` for the express `views` path are no longer needed (4.x renders with preact).

The package now builds from the repo root and installs the whole workspace.

It provides two programs:
- `immich-public-proxy` (the existing gallery proxy)
- `immich-public-proxy-upload` (the new optional upload service)

IPP 4 requires Immich 3.0.0 or newer and no longer reads some old config keys.
There is a release note under Backward Incompatibilities.

## Module

Adds `services.immich-public-proxy.upload.{enable,port,openFirewall}`. This runs
`immich-public-proxy-upload` as a second unit that:
- reuses the proxy unit's hardening and environment (so `PUBLIC_BASE_URL` set on the
  proxy unit is also set on the upload unit), and
- reads the same `settings` file (it reads only `ipp.upload.*` and a few shared options).

It must be reachable from the browser either under `/upload` on the IPP hostname or on its
own hostname with `settings.ipp.uploadUrl` set, which is left to the user's reverse proxy.
The NixOS test now enables it and checks `/healthcheck` returns `upload-ok`.

Also adds myself as a co-maintainer.

## Testing

I run this on my NAS (x86_64-linux, Immich 3.3.3) behind a Cloudflare Tunnel and Caddy.
Gallery pages, video and uploads all work with a shared link that allows uploads.

## AI disclosure

I used an LLM coding assistant (pi w/ Claude Sonnet 5.5) to help with this as this is my first contribution to Nixpkgs. It drafted the initial package/module changes. I reviewed the changes, built the package and ran the services against a real Immich instance on my own machine and tuned up the final code before submitting.

cc @Jaculabilis

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579003
base-commit: c5e84259db277e11519aba5480b85439486d972f
