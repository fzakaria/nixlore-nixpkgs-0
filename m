From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: add Krisp patcher
Date: Thu, 02 Apr 2026 18:58:48 +0000
Message-ID: <506089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506089
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Krisp is Discord's proprietary noise cancellation feature. On nixpkgs it fails to load because patchelf/code signing changes cause the module's built-in signature verification to fail (see #195512)

This PR binary-patches `discord_krisp.node` to bypass the signature check, deploys the patched module to the user's Discord config dir at runtime, and handles macOS ad-hoc re-signing

There was a prior attempt (and this was inspired by it):

- #290077 Binary-patched Krisp using hardcoded mangled C++ symbol names looked up via `objdump`. This approach _technically works_. Locating `IsSignedByDiscord` by its mangled symbol and patching it is functionally equivalent to what we do here. 

The problem is maintenance: If the symbol gets stripped/renamed entirely (which Discord could do at any time), the approach breaks with no fallback. Also see https://github.com/NixOS/nixpkgs/pull/290077#pullrequestreview-1891626076

Here is how my patch works (conceptually):

On ELF, the patcher finds a unique byte pattern in `.text` that corresponds to the MD5 comparison in the signature check (`pmovmskb` + `cmp $0xffff`), walks back to the function start, and overwrites it with `mov eax, 1; ret`

On Mach-O (macOS), it starts from the `_SecStaticCodeCreateWithPath` import stub and walks callers upward, each hop is the single unique caller of the previous target. When the chain fans out (multiple callers), we've found `IsSignedByDiscord()` and patch it to return true. Then re-sign with `darwin.signingUtils`

At runtime, `deploy-krisp.py` copies the patched module into the user's config dir before Discord starts. It uses a SHA-256 marker to skip redeployment on subsequent launches and to catch cases where vanilla Discord overwrites our files (macOS APFS case-insensitivity). On fresh installs it waits for Discord to bootstrap its core modules before writing to `installed.json`

I'm keeping it off by default tho, using Krisp with a modified Discord client _probably_ violates Discord's ToS. _But_, using Vencord/Equicord/Moonlight already violates those same terms, so enabling Krisp alongside them doesn't introduce any new ToS risk

Closes #195512

Tested on NixOS and Nix-Darwin

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506089
base-commit: f8a6714c1bf7e3b53df001722eda504c681318b4
