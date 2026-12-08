From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Tue, 08 Dec 2026 20:36:17 +0000
Message-ID: <564975.c7530470717@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#issuecomment-7530470717
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @Guelakais. You're right, the release-tarball repackaging wasn't the proper approach. I've reworked the PR:

- **Source builds.** All packages now use `fetchFromGitHub` with `buildNpmPackage` (Node 22) and a pinned `npmDepsHash`. They compile the TypeScript from the tagged sources and use the standard npm install hook; nothing is installed from release tarballs anymore. Stellar Burst's native directory-snapshot addon is now compiled from its C source during the build, and the prebuilt `.node` files in the repository are deleted first.
- **Versions.** Updated to the current releases: Stellar Burst 0.7.0, Stellar Loom 0.5.0 and Solar Sail 0.3.0.
- **Platforms.** Built and tested on `aarch64-darwin`, `aarch64-linux` and `x86_64-linux` (details below).
- **`sourceRoot`** is removed everywhere.
- **`__structuredAttrs` / `strictDeps`** are removed from the `passthru.tests` `runCommand`s. I kept `__structuredAttrs = true;` on the packages themselves, because the stdenv manual says "All new top level packages must enable `__structuredAttrs`". Happy to drop it if that's out of date.
- **Smoke tests** now run through `${lib.getExe python3}` as you suggested. I also added `versionCheckHook` and `nix-update-script`.
- **Nebular Fusion** is removed from this PR. It's a Tauri desktop app, not a Python package: `python3` was only the smoke-test runner, which I should have made clearer. A proper Rust/Tauri source build is a much larger job, so I'll send it as a separate PR rather than keep a binary repackage here.

### Verification at 8c003b4e39ded040c51d958efc4f38f7acf263eb

`nix-build -A <pkg> -A <pkg>.tests.smoke` for all three packages:

| system | stellar-burst (+ smoke) | stellar-loom (+ smoke) | solar-sail (+ smoke) |
| --- | --- | --- | --- |
| aarch64-darwin | ✅ | ✅ | ✅ |
| aarch64-linux | ✅ | ✅ | ✅ |
| x86_64-linux | ✅ | ✅ | ✅ |

- Both Linux systems were built natively on GitHub-hosted runners (`ubuntu-24.04` and `ubuntu-24.04-arm`) with `sandbox = true`: [run 48155037224](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/48155037224).
- On the darwin host the daemon ignores client sandbox settings for my user, so I'm not claiming a sandboxed darwin build.
- The nixpkgs CI formatter (`ci -A fmt`) reports no changes, and `lib/tests/maintainers.nix` passes.
