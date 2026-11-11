From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lix: don't emit an empty lix-daemon-xp1.socket unit
Date: Wed, 11 Nov 2026 16:19:25 +0000
Message-ID: <586793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586793
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`systemd.sockets."lix-daemon-xp1".wantedBy` guards only the `wantedBy`
value with `lib.mkIf enableExperimentalRpc`. When `rpc-sockets` is not
enabled (via `experimental-features` or `extra-experimental-features`),
the value filters to empty, but the nested attribute definition still
creates the `systemd.sockets."lix-daemon-xp1"` key, so NixOS generates
a unit file for it.

With the current `pkgs.lix` (2.95) the package does not ship the
`lix-daemon-xp1` units (they were added in Lix 2.96), so the generated
file is standalone — and empty except for section headers, without any
`Listen*` directive:

```
$ cat .../unit-lix-daemon-xp1.socket/lix-daemon-xp1.socket
[Unit]

[Socket]
```

systemd rejects that unit; `systemd-analyze verify` fails with

```
lix-daemon-xp1.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.
Unit lix-daemon-xp1.socket has a bad unit file setting.
```

This affects every machine with `nix.package = lix` (daemon enabled)
that has not opted into the experimental `rpc-sockets` feature — with
Lix 2.95 the empty unit is emitted regardless of anything else. At
runtime it is inert (never wanted), but the invalid unit file makes
`systemd-analyze verify` fail on the generated unit set.

Guard the whole attrset instead — matching the shape already used for
the `lix-daemon-xp1@` service right below: with the feature off, the
definition is filtered entirely and no unit file is emitted; with the
feature on, the merged socket configuration is unchanged (verified by
comparing `config.systemd.sockets."lix-daemon-xp1"` before/after:
identical, `wantedBy = [ "sockets.target" ]` in both).

## Testing

On current master, with `nix.package = pkgs.lix; nix.daemon.enable = true;`
and without `rpc-sockets`:

- before: the built unit directory contains the empty
  `lix-daemon-xp1.socket`; `systemd-analyze verify` on it fails with the
  messages above
- after: no `lix-daemon-xp1.socket` artifact at all; verify is clean
- with `experimental-features = [ "rpc-sockets" ]`: evaluated socket
  configuration identical before/after

The invalid unit was originally caught by a `systemd-analyze verify`
gate running over the built unit set of a NixOS fleet (which is how the
issue was noticed after a nixpkgs bump).

*This change and the description were prepared with assistance from an
LLM coding agent (OpenCode, ZhipuAI GLM-5.3); the reproduction and
evaluation equivalence were reviewed and verified by the submitter.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586793
base-commit: 0973f30150f8c959aaf7222c5f9d30b93c92c2c8
