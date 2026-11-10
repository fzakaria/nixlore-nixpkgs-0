From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amazon-quick: init at 1.2.4308
Date: Tue, 10 Nov 2026 14:27:47 +0000
Message-ID: <586148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586148
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Amazon Quick](https://aws.amazon.com/quick/desktop/) desktop app, the desktop client for AWS's agentic AI workspace (https://quick.aws.com).

- Only `aarch64-darwin`: upstream only publishes an arm64 macOS build.
- The public download link (`desktop.downloads.quick.aws.com/mac/arm64/Amazon-Quick.dmg`) has no version in it, so it can't be pinned. Instead, the source is the versioned zip listed in the app's own electron-updater feed (`dist/main/update/channelConfig.js` inside `app.asar` points at `https://d7h018h13orvv.cloudfront.net/darwin/arm64/quick-external-cloud-mac.yml`). The package fetches the same objects through AWS's official download domain, `https://desktop.downloads.quick.aws.com/darwin/arm64/...`: the manifest is identical and the zip has the same S3 ETag. The hash is the `sha512` from that manifest.
- `passthru.updateScript` reads that manifest and calls `update-source-version`, so updates don't need to download the ~600 MB artifact.
- `dontFixup = true` keeps the upstream code signature.

Tested on aarch64-darwin:
- `nix-build -A amazon-quick`
- `codesign --verify --deep --strict` on the resulting `.app` passes.
- The app launches.
- The update script, run from an older version (`0.1000.20039`), bumps back to `1.2.4308` with the correct hash.

AI disclosure: this package and this PR description were written with the pi coding agent (Claude Opus 5.5) and reviewed by me. The commit has an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586148
base-commit: cb95d41730e626dd99730aaf7b5655f6e4b30e38
