From: "Sim-hu" <Sim-hu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beam: add erlang_24 package set for Elixir 1.15 / OTP 24
Date: Fri, 27 Mar 2026 11:12:07 +0000
Message-ID: <504021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504021
X-GitHub-Login: Sim-hu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `beam.packages.erlang_24` with Erlang/OTP 24.3.4.17
- Enables `beam.packages.erlang_24.elixir_1_15` for reproducing Elixir 1.15 / OTP 24 environments
- Includes a minimal GCC 14+ compatibility patch (rename `bool` variable in `erts/emulator/beam/dist.c`)

## Motivation
`elixir_1_15` exists in nixpkgs with `minimumOTPVersion = "24"`, but `beam.packages.erlang_24` was removed when OTP 24 reached EOL. This makes it impossible to use the Elixir 1.15 / OTP 24 combination that some projects still test against in CI (e.g. `wojtekmach/req`).

## Changes
- `pkgs/development/interpreters/erlang/24.nix` — new file, OTP 24.3.4.17 version definition
- `pkgs/top-level/beam-packages.nix` — add `erlang_24` to interpreters and packages, with a `postPatch` to rename a `bool` variable that conflicts with the C23 keyword in GCC 14+

## Testing
- `nix eval` confirms `erlang_24` appears in `beam.packages`
- `nix build .#beam.packages.erlang_24.erlang` builds successfully
- `nix build .#beam.packages.erlang_24.elixir_1_15` builds successfully
- Runtime verification:
```
Erlang/OTP 24 [erts-12.3.2.17] [source] [64-bit] [smp:8:8] [ds:8:8:10] [async-threads:1] [jit]
Elixir 1.15.7 (compiled with Erlang/OTP 24)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504021
base-commit: f9fcc5ed2effac42cf41c978b69b4d324cf02f87
