From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zerobyte: fix build reproducibility
Date: Thu, 05 Nov 2026 07:55:20 +0000
Message-ID: <583504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583504
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fix the nondeterministic build output reported in the open issue [Unreproducible Package: zerobyte #583268](https://github.com/NixOS/nixpkgs/issues/583268).

Nitro embeds the current build time in `.output/nitro.json` and public asset modification times in `.output/server/index.mjs`. Parallel asset processing also makes the generated asset order depend on completion order.

Patch Nitro during configuration to:
- Use `SOURCE_DATE_EPOCH` for the embedded build and asset timestamps.
- Sort the completed asset map before serialization.

The substitutions are applied after copying `node_modules`, leaving the fixed-output dependency hash unchanged.

Resolves #583268.

## Testing

Verified on x86_64-linux with sandboxing enabled:

```sh
nix-build . -A zerobyte --no-out-link
nix-build . -A zerobyte --check --keep-failed --no-out-link
```

Both passed; the rebuild produced bit-for-bit identical outputs. Formatting and Nix evaluation also passed. A focused regression test reproduced the original differences and confirmed stable timestamps and asset ordering after the substitutions.

## AI disclosure

The patch, commit message, and this PR description were prepared with OpenCode using GPT-6.1 Sol. Verification included an AI-generated focused regression test and the full Nix rebuild check. I have reviewed and understood the patch before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583504
base-commit: 04feb63f3f5cd49da3fad931e8f50a1ccf646d83
