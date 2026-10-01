From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Thu, 01 Oct 2026 08:00:46 +0000
Message-ID: <564893.r5376550682@nixpkgs.nixlore.dev>
In-Reply-To: <564893@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#pullrequestreview-5376550682
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, the fix works — approving.

## Verification (x86_64-linux)

`nixpkgs-review pr 564893 --no-shell`:

```
--------- Report for 'x86_64-linux' ---------
1 package built:
qq
```

The FOD now keeps the upstream filename, so `unpackPhase` finds `_tryDpkgDeb` and proceeds:

- `…-QQ_3.2.34_260924_amd64_01.deb` (187 MB, `Debian binary package (format 2.0)`)
- `…-qq-3.2.34-2026-09-24`

I also launched `$out/bin/qq` from the built output: the app starts and renders correctly.

## On `nix build` vs `nixpkgs-review`

For this PR they are equivalent — both end up evaluating and building the exact same `qq` derivation, so there is no tool-level difference that could explain the earlier `unpackPhase` failure. That failure was a real bug in the derivation (the FOD name dropped the `.deb` suffix) and `nix build` would have failed identically on the same revision.

The differences that exist in general, none of which matter here:

- `nixpkgs-review` builds the PR **merge commit** in its own worktree (so it also catches merge conflicts); `nix build` builds your working tree.
- `nixpkgs-review` enables `allowUnfree` by default, which is why `qq` builds there without extra flags while plain `nix build` needs `NIXPKGS_ALLOW_UNFREE=1 --impure`.
- `nixpkgs-review` evaluates and builds the whole set of affected packages (here only `qq`); `nix build -f . qq` builds just the attribute you name.
- It additionally applies stricter eval options (`--no-allow-import-from-derivation`, `lint-url-literals fatal`, …).

For a single unfree package the result is the same; the only practical difference is the `allowUnfree` default.

_Disclosure: this review and test run were produced with AI assistance (OpenCode / DeepSeek V4.1 Flash)._

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
