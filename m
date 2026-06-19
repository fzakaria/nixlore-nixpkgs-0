From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nspawn: `switch-to-configuration` fails (status 4/NOPERMISSION) in nspawn tests
Date: Fri, 19 Jun 2026 21:37:48 +0000
Message-ID: <533438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533438
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nspawn driver (#478109) throws `4/NOPERMISSION` on privileged operations, like for `switch-to-configuration` (used in deployment tests):

- `resolvconf`: uses `setfacl`, which nspawn tests' tmpfs doesn't support
- `suid-sgid-wrappers`: uses `setcap` / `chmod u+s`, which need permission the nspawn driver doesn't offer

### Steps to reproduce

on [repro](https://github.com/NixOS/nixpkgs/commit/6e0a9d06b798164968ab13cc7896470c5f2ba9a4) run:

```
nix-build --no-out-link -E 'let pkgs = import ./. { system = "x86_64-linux"; }; in (import ./nixos/lib/testing-python.nix { inherit (pkgs) system pkgs; }).runTest (import ./nixos/tests/nspawn-activation.nix)'
```

### Expected behaviour

`switch-to-configuration` works in nspawn tests

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533438
