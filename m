From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netbird
Date: Sat, 22 Aug 2026 05:26:08 +0000
Message-ID: <543380.c5378187254@nixpkgs.nixlore.dev>
In-Reply-To: <543380@nixpkgs.nixlore.dev>
References: <543380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543380#issuecomment-5378187254
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can take this one.

The title says build failure, but nothing about the `netbird` package is broken. What fails is the
NixOS module: with `systemd.enableStrictShellChecks = true`, `unit-script-netbird-<name>-pre-start`
fails `shellcheck` and takes the whole system closure down with it.

Reproduced on current master (`a9f88d607`) rather than assumed, using a throwaway config with just
`services.netbird.clients.nb_test.port = 51820` and strict checks on, building only
`config.systemd.units."netbird-nb_test.service".unit`:
```
NB_WIREGUARD_PORT=51820
^---------------^ SC2034 (warning): NB_WIREGUARD_PORT appears unused. Verify use (or export if used externally).
error: Cannot build '/nix/store/...-unit-netbird-nb_test.service.drv'.
```
The cause is a one-character-class bug at
[`netbird.nix:810`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/netbird.nix#L810):
```nix
export ${toShellVars client.environment}
```
`toShellVars` emits one assignment per line, so `export` applies only to the first line and every
other variable is a bare assignment. That is both why `shellcheck` flags all of them but
`NB_CONFIG` (the alphabetically first one, which is also the only one the script reads), and a real
latent bug: the module means to export eight variables and exports one.
```
$ printf 'export FIRST=1\nSECOND=2\nTHIRD=3\nenv | grep -E "^(FIRST|SECOND|THIRD)="\n' | bash
FIRST=1
```
Fix I am testing keeps `toShellVars` and its quoting, and exports the names afterwards:
```nix
${toShellVars client.environment}
export ${concatStringsSep " " (attrNames client.environment)}
```
`set -o allexport` around the block, which `radicle/ci-broker.nix` uses for the same job, does not
work here: `shellcheck` does not model it and still reports SC2034. I checked, it is the only other
`toShellVars` block in a script anyone exports, and `netbird.nix:810` is the only place in the tree
with the broken `export ${toShellVars ...}` shape.

PR shortly.
