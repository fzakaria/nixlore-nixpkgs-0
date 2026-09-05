From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.monero.rpc.password writes the password into the world-readable Nix store
Date: Sat, 05 Sep 2026 10:51:36 +0000
Message-ID: <560157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560157
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`services.monero.rpc.password` is `types.str`, and its value is interpolated
into `pkgs.writeText "monero.conf"`. The resulting file lives in
`/nix/store`, which is `-r--r--r--`, so the password is readable by every
user and every process on the machine.

**Steps to reproduce**

```nix
services.monero = {
  enable = true;
  rpc.user = "canary";
  rpc.password = "CANARY-NOT-A-REAL-SECRET-9137";
};
```

```
$ ls -l /nix/store/...-monero.conf
-r--r--r-- 1 root root 226 Jan  1  1970

$ grep rpc-login /nix/store/...-monero.conf
rpc-login=canary:CANARY-NOT-A-REAL-SECRET-9137

$ runuser -u nobody -- grep -c CANARY-NOT-A-REAL-SECRET-9137 /nix/store/...-monero.conf
1
```

**What makes this worth reporting rather than obvious**

The module already has the mechanism to avoid this, and documents it: the
`environmentFile` option is `types.nullOr types.path`, `preStart` runs
`envsubst` over the config file into `${cfg.dataDir}` under `umask 077`, and
the description says secrets may be passed "by specifying placeholder
variables in the Nix config and setting values in the environment file".

That works today. Setting `rpc.password = "$MONERO_RPC_PASSWORD"` and
supplying the value through `environmentFile` keeps the secret out of the
store entirely.

The gap is that nothing points a user there from the option that most needs
it. `rpc.password`'s description is "Password for RPC connections.", and the
documented example for `environmentFile` uses `mining.address` — a public
value. The straightforward reading of the option is to put the password in
it, and that silently produces a world-readable copy.

**Possible fixes, in increasing order of work**

1. Document it at the option: note in `rpc.password`'s description that a
   literal value is written to the Nix store and that a `$PLACEHOLDER` with
   `environmentFile` is the way to avoid it. Change the `environmentFile`
   example from `mining.address` to `rpc.password`, since that is the option
   the mechanism exists for.
2. Add `rpc.passwordFile` (`types.nullOr types.path`) alongside it, and have
   `preStart` compose the `rpc-login` line at runtime rather than at build
   time.
3. Use monerod's own environment support: it reads `RPC_LOGIN` when
   `--rpc-login` is absent (`src/rpc/rpc_args.cpp`, `use_rpc_env`), so the
   `rpc-login=` line could be dropped from the config file entirely and
   passed through the existing `EnvironmentFile` instead.

This is an instance of the pattern tracked in #24288, which does not list
monero among its services.

I am happy to open a PR for (1), or for (2) if that is the direction you
would prefer — I would rather ask which before writing it.

Disclosure: this report was drafted with LLM assistance (Claude Opus 5, via
Claude Code). I did not run this on a NixOS host or VM; I evaluated the
module directly with Nix on Ubuntu under WSL (`nix-instantiate --eval`
against `nixos/modules/services/networking/monero.nix`, intercepting the
module's `pkgs` via `specialArgs` to capture the exact `writeText` derivation
it builds), then built that derivation to get the real store path,
permissions and content shown above. The store path shown above is the one
this module's own `preStart` interpolates for this config, because the
derivation was built from the module's own `pkgs` (captured via
`specialArgs`) rather than a re-implementation — not a guess at what a booted
system would produce. `writeText` is deterministic for a given `pkgs`: same
inputs, same content, same `-r--r--r--` permissions. What I have not done is
boot a NixOS system or run `monerod` itself. The store path, permissions and
unprivileged read are what my terminal printed. I read the
module and monerod's `rpc_args.cpp` (upstream `monero-project/monero`,
master) directly and am accountable for the claims about both.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560157
