From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nextcloud-whiteboard-server: 1.3.1 -> 2.1.0
Date: Tue, 20 Oct 2026 21:09:16 +0000
Message-ID: <576552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576552
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a good idea to copy what `nextcloud-notify_push` does [here](https://github.com/NixOS/nixpkgs/blob/b0139d3a633934842b3925c3d4a446e2713d31a0/pkgs/servers/nextcloud/packages/default.nix#L55) and [here](https://github.com/NixOS/nixpkgs/blob/b0139d3a633934842b3925c3d4a446e2713d31a0/pkgs/servers/nextcloud/notify_push.nix#L28) to keep the app and backend versions in sync?

I opened a PR upstream about fixing the lockfile so it includes dependency hashes as required by `fetchNpmDeps`: https://github.com/nextcloud/whiteboard/pull/1421. For now I added a `npm-lockfile-fix` step in `postFetch`.

The need for `--legacy-peer-deps` is more mysterious to me but I believe the issues there trace back to `@nextcloud/stylelint-config`. I think avoiding it would require a new release of `@nextcloud/stylelint-config` including https://github.com/nextcloud-libraries/stylelint-config/pull/185 and for upstream to bump `package-lock.json` to include it :/

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576552
base-commit: 8d164f8a4d4e46a3f3b904274a05252b6737513b
