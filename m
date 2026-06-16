From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Tue, 16 Jun 2026 20:16:03 +0000
Message-ID: <532447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package.nix — moved the three real binaries to $out/libexec/kiro-cli/, then in
  postFixup:
  
  1. Force autoPatchelfPostFixup to run early (it normally runs after our hook),
  so kiro-cli-chat is patched and runnable.
  2. Run kiro-cli-chat chat --tui --agent-engine=v2 once with a 30s timeout and
  KIRO_API_KEY=dummy so it skips OAuth and reaches the asset-extraction step.
  3. Stash bun.sha256, tui.js, tui.js.sha256 under $out/share/kiro-cli/. Discard
  the extracted bun.
  4. Run zero-embedded-bun.py to zero the 101 MiB bun blob in-place inside
  kiro-cli-chat.
  5. Generate three thin wrappers in $out/bin/ from the template.
  
  zero-embedded-bun.py — locates the bun blob deterministically by searching for
  the unique 64-char bun.sha256 hex string (the byte right after bun's last
  byte) and computes bun_start = sha_pos − bun_size. After verifying the bytes
  match the extracted bun, it overwrites them with zeros.
  
  kiro-cli-wrapper.sh — single template used for all three wrappers. Each
  invocation:
  
  - Resolves dataDir from $KIRO_DATA_DIR, $XDG_DATA_HOME, or $HOME (graceful
  no-op when none are set, so --version/--help work in restricted environments).
  - ln -sfn bun → ${pkgs.bun}/bin/bun and tui.js → $out/share/kiro-cli/tui.js.
  - Copies the two .sha256 files.
  - execs the real binary in libexec.
  
  Why this works
  
  The runtime extraction-skip check in kiro-cli-chat compares the on-disk
  bun.sha256 content to an embedded hash, but never re-hashes the bun bytes
  themselves. Our wrapper drops in the matching .sha256 and a symlink to
  nixpkgs' bun (also 1.3.13). kiro-cli-chat sees its assets are up-to-date,
  skips extraction, and execs the symlinked nixpkgs bun, which is autopatchelf'd
  and works on NixOS.
  
  Verification
  
  - nix-build succeeds.
  - kiro-cli --version and kiro-cli chat --tui --agent-engine=v2 both work;
  strace confirms nixpkgs bun is exec'd.
  - The 101 MiB bun region in kiro-cli-chat is fully zeroed (sampled at start
  and 50 MiB in).
  - Cache-compressed NAR (zstd -19): 83 MB → 57 MB (~26 MB less to download from
  cache.nixos.org).
  - Runtime closure picks up bun, coreutils, bash, glibc correctly.


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532447
base-commit: 9880c970812068782d524cc46623325ba43d818c
