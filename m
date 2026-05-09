From: "mplibunao" <mplibunao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ghui:_npmDeps_prePatch_fails_on_Apple_Silicon_=E2=80=94_`SSL=5F?= =?utf-8?q?CERT=5FFILE=3D/no-cert-file.crt`_breaks_`npm_install_--package-?= =?utf-8?q?lock-only`?=
Date: Sat, 09 May 2026 08:27:09 +0000
Message-ID: <518315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518315
X-GitHub-Login: mplibunao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bug

`nix build nixpkgs#ghui --no-link` fails on `aarch64-darwin` because the `npmDeps` FOD can't reach `registry.npmjs.org`:

```
npm error code UNABLE_TO_GET_ISSUER_CERT_LOCALLY
npm error errno UNABLE_TO_GET_ISSUER_CERT_LOCALLY
npm error request to https://registry.npmjs.org/@effect%2fatom-react failed,
  reason: unable to get local issuer certificate
```

## Diagnosis

The `npmDeps` derivation has a `prePatch` that runs `npm install --package-lock-only` to resolve a workspace-internal dep before the Rust prefetcher takes over:

https://github.com/NixOS/nixpkgs/blob/68a8af9/pkgs/by-name/gh/ghui/package.nix#L26-L32

```nix
prePatch = ''
  export HOME=$TMPDIR
  npm pkg set 'dependencies.@ghui/keymap=file:packages/keymap'
  npm pkg delete 'devDependencies.@ghui/keymap'
  npm install --package-lock-only --ignore-scripts --no-audit --no-fund
'';
```

The fetcher-v3 infra sets `SSL_CERT_FILE=/no-cert-file.crt` in the FOD env (verified via `nix derivation show`). The Rust `prefetch-npm-deps` honors `NIX_SSL_CERT_FILE` and bypasses this, but `npm` honors `SSL_CERT_FILE` and fails immediately.

`cacert` is not in `npmDeps.nativeBuildInputs`, so its setup hook (which would export a working `SSL_CERT_FILE`) never runs.

## Verified fix

Adding `cacert` to `npmDeps.nativeBuildInputs` — the setup hook then sets `SSL_CERT_FILE` to a valid bundle and `npm install --package-lock-only` succeeds.

Tested via overlay:

```nix
pkgs.ghui.overrideAttrs (old: {
  npmDeps = old.npmDeps.overrideAttrs (oldDeps: {
    nativeBuildInputs = (oldDeps.nativeBuildInputs or []) ++ [ pkgs.cacert ];
  });
})
```

## Second issue: npmDepsHash mismatch

After applying the fix above, the build progresses but reveals a second bug — the pinned `npmDepsHash` doesn't match what the FOD actually produces:

```
specified: sha256-GYGegGw80M5T2wETreP95OrCn7F7XxlZcZWy9TjbCHY=
got:       sha256-ptYXwk1LPd4qQxHaXGZvZ67t5ET9GMfiKRNVNhKL60A=
```

Overriding `outputHash` to the `got` value lets the full build complete and produces a working binary (`ghui --version` → `0.4.6` on aarch64-darwin).

It's possible the original `npmDepsHash` was generated under conditions where the prePatch happened to succeed (cached env, different fetcher version) — but as currently checked in, the package can't be built from scratch on a clean machine.

## What I tested

1. `nix build nixpkgs#ghui --no-link` (registry pin `68a8af9`) → fails as above ❌
2. `nix build` against my dotfiles flake's pinned nixpkgs → fails identically ❌
3. Overlay adding `pkgs.cacert` to `npmDeps.nativeBuildInputs` → TLS error gone, hash mismatch surfaces ✅
4. Overlay above + corrected `outputHash` → full build completes, binary runs and reports `0.4.6` ✅

A first attempt at fixing — `export SSL_CERT_FILE=$NIX_SSL_CERT_FILE` inside the prePatch — did **not** work; `cacert` in `nativeBuildInputs` is what actually fixes it.

## Environment

- `aarch64-darwin`, Determinate Nix
- nixpkgs `68a8af93ff4297686cb68880845e61e5e2e41d92` (2026-05-07)
- No cache hit on `cache.nixos.org` for `ghui-0.4.6` at time of filing (404), so the FOD has to build locally on every Apple Silicon user's machine until Hydra publishes it

## Notify maintainers

@kitlangton (PR #516225 author)

cc @kubukoz (merger)

---

Disclosure: this report was drafted with the help of Claude Code. The diagnosis and both fixes were verified locally before filing, and the second iteration of this issue (current text) replaces a speculative "Suggested fix" with the tested one above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518315
