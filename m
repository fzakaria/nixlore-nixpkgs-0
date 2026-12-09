From: "OmerFarukOruc" <OmerFarukOruc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secretspec: 0.21.1 -> 0.22.0
Date: Wed, 09 Dec 2026 20:11:16 +0000
Message-ID: <599783.r6268324476@nixpkgs.nixlore.dev>
In-Reply-To: <599783@nixpkgs.nixlore.dev>
References: <599783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599783#pullrequestreview-6268324476
X-GitHub-Login: OmerFarukOruc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209201116.cOc9kazAYEqBnfTI3oZRZ1YT6-jvFS8Jd3qMY9bE3QA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599783`
Commit: `9b8fbc156326ced2b1721b997e3de4690e0d7bd6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- haskellPackages.secretspec

  ✅ 1 package built:

- secretspec

---

haskellPackages.secretspec
<pre>/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/hpc-ghc-9.12.4.20261102
Using hsc2hs version 0.68.10 found on system at:
/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/hsc2hs-ghc-9.12.4.20261102
Using hscolour version 1.25 found on system at:
/nix/store/plwwfbld4lcm5f62dx40b6ddhb9v38yc-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/ld
No pkg-config found
Using runghc version 9.12.4.20261102 found on system at:
/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/runghc-9.12.4.20261102
Using strip version 2.46 found on system at:
/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) C library: secretspec
</pre>

---

I ran this with `nixpkgs-review` on one x86_64-linux machine, not with `nixpkgs-review-gha`, so aarch64-linux and Darwin are not covered.

- `haskellPackages.secretspec` fails the same way without this PR. `nix build github:NixOS/nixpkgs/1c3422a68c8da0f44d017d2789366907d44fc06f#haskellPackages.secretspec` (the base commit) also ends with `Missing (or bad) C library: secretspec`.
- The built binary prints `secretspec 0.22.0` and links `libcrypto-awslc.so.1` from `aws-lc-5.14.0`. With a one-secret `secretspec.toml`, `API_TOKEN=example-token secretspec run --provider env --reason test -- sh -c 'printf "API_TOKEN=%s\n" "$API_TOKEN"'` prints `API_TOKEN=[REDACTED]`.
- `nix eval --raw github:NixOS/nixpkgs/<rev>#pkgsCross.mingw-msvcrt-x86_64.secretspec.drvPath` gives a derivation on the base commit and fails on 9b8fbc156 with `Refusing to evaluate package 'aws-lc-5.14.0' ... because it is not available on the requested hostPlatform`. Should `meta.platforms = lib.platforms.unix;` be added?
- Nit: the commit body has only the `Assisted-by` trailer. CONTRIBUTING.md, "Writing good commit messages", asks a version update for a reference to the release notes, such as https://github.com/cachix/secretspec/releases/tag/v0.22.0.

Disclosure: an AI agent (Claude Code) ran these commands for me, and GPT Sol 6.2 (Codex) read the diff. Each point above comes from the output of a command that ran on my machine.
