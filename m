From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pingvin-share-x: init at 1.22.3; nixos/pingvin-share-x: init
Date: Sun, 25 Oct 2026 17:44:19 +0000
Message-ID: <578917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578917
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Pingvin Share X](https://github.com/smp46/pingvin-share-x) 1.22.3 ([changelog](https://github.com/smp46/pingvin-share-x/releases/tag/v1.22.3)), a self-hosted file sharing platform, with a `services.pingvin-share-x` module and a NixOS test. It is the maintained fork of Pingvin Share, which was removed in #459713 after upstream was archived. Moving to this fork was suggested in that PR.

I made it a new package and module rather than reviving `pingvin-share`. The fork no longer matches what the old expression assumed: it has a Next.js standalone frontend, Prisma 6, and a mutable images directory for uploaded logos. Its option names and state paths also differ, so the `mkRemovedOptionModule` for `services.pingvin-share` stays as it is.

Notes:

- `backend` and `frontend` are separate `buildNpmPackage`s in `passthru`. The top-level derivation holds the `-backend`, `-frontend`, `-migrate` and `-seed` wrappers, which use `prisma-engines_6` from nixpkgs.
- Two patches to the backend:
  - it binds to `BACKEND_HOST`, because upstream always listens on all interfaces. The module defaults this to `127.0.0.1`;
  - it writes uploaded logos to `/var/lib/pingvin-share-x/images`, and the frontend serves `/img` from there.
- The backend fails to start if `config.yaml` has no `initUser.enabled`, so the module defaults it to `false` in the generated file.
- The optional nginx vhost overwrites `X-Forwarded-For` with `$remote_addr` instead of appending to it, which is why it does not use `recommendedProxySettings`. Otherwise clients could spoof the address the rate limiter sees when `trustProxy` is on.
- `sourceProvenance` includes `binaryNativeCode` for the prebuilt sharp/libvips binaries from npm.

Testing (x86_64-linux, sandboxed, base 3925b2357095):

- `nix-build -A pingvin-share-x` and `nix-build -A nixosTests.pingvin-share-x` both pass.
- `nixpkgs-review wip --staged` built `pingvin-share-x`. `rev HEAD` could not merge on my shallow clone, so I used `wip --staged` instead.
- `nix-build nixos/release.nix -A manual.x86_64-linux` passes.
- treefmt reports no changes.

Disclosure: these changes, the commit messages and this description were written with Claude Code (Claude Opus 5.5). Both commits carry an `Assisted-by:` trailer. This is a port of a package and module I use in my own configuration. The PR stays a draft until I have reviewed the full diff myself, as required by the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578917
base-commit: 2aaa420fb8e8608fa349064db1ae2618127e5f5d
