From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: switch after a Nix bump hangs forever on the store migration when a long-lived daemon client (nix-serve/nixd) is connected
Date: Sun, 06 Dec 2026 10:15:35 +0000
Message-ID: <598271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598271
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- 26.11 (`26.11.20261203`), nixpkgs rev `2786a2a72088ecf32aea5b3ec52099e6a7cff78f`
- x86_64-linux, flakes

The running system was built from nixpkgs `c56a87d8e41ce69bd2af57eb35dcc117a9dfca33` (nix 2.34.9, `nixos-rebuild-ng-26.05`); the new system has nix 2.35.6, `nixos-rebuild-ng-26.11`.

### Describe the bug

A switch across the nix version bump never completes. The command sits forever with no further output and never activates; the same happens on every retry.

The wedged process tree:

```
nixos-rebuild-ng ... switch --flake .#nuc          (the re-exec'd 26.11 script)
└─ nix-instantiate --find-file nixos-system       (0 CPU, blocked 20+ min)
```

`find-file` is the first Nix call the script makes; run as an untrusted user it returns in 0.045 s, so the lookup itself is not slow.

### Cause

1. Before building, `nixos-rebuild-ng` re-execs the `nixos-rebuild` from the **target** configuration: `services.reexec()` (`nixos_rebuild/services.py:23` builds `config.system.build.nixos-rebuild`, `os.execve` at `:68`), called from `__init__.py:377`. After a nixpkgs update, the first switch therefore runs the **new** nix (2.35.6) as root while the running daemon is still 2.34.9.
2. As a trusted user, root opens the local store directly (no daemon), so this client is the one that has to apply store DB migrations. Nix 2.35.6 added one (`src/libstore/local-store.cc:638`, from NixOS/nix#15439):

   ```cpp
   maybeUpgrade("20260309-drop-redundant-indexreferrer", "drop index if exists IndexReferrer");
   ```

3. `LocalStore` checks migrations on every write open (`local-store.cc:341`) and calls `acquireWriteLock()` (`:342`) — an **exclusive** `flock` on `/nix/var/nix/db/big-lock`.
4. Every daemon worker with an open store connection holds that lock **shared** for the connection's lifetime. Any long-lived daemon client does this: `nix-serve` keeps one connection open permanently, and an editor's `nixd` behaves the same. The exclusive lock can therefore never be granted, and the client waits forever.
5. The explanatory line, `waiting for exclusive access to the Nix store...`, goes to stderr, which `nix.find_file()` captures (`nix.py`, `capture_output=True`) — the user sees nothing.

`/proc/locks` while wedged (inode 126877710 = `/nix/var/nix/db/big-lock`):

```
FLOCK  ADVISORY  READ  74318 fe:00:126877710 0 EOF
-> FLOCK ADVISORY WRITE 2030990 fe:00:126877710 0 EOF
```

- `74318` = `nix-daemon 1271`, the daemon worker serving `nix-serve` (up 8 days; no HTTP clients connected at the time)
- `2030990` = the stuck `nix-instantiate`
- no other holders; the daemon keeps serving other clients normally.

The schema *integer* is not involved: `/nix/var/nix/db/schema` is 10, and `nixSchemaVersion` is 10 in both 2.34.9 and 2.35.6. The pending item is the named `SchemaMigrations` row; the table is empty.

### Steps to reproduce

1. Running NixOS with nix 2.34.9 and `services.nix-serve.enable = true` (or any long-lived daemon client, e.g. `nixd`).
2. Update the flake so the new system has nix 2.35.6 (26.11).
3. `sudo nixos-rebuild switch --flake .#host`.
4. The re-exec'd 26.11 script blocks forever on the big lock at its first `nix-instantiate`, before evaluating or building the system.

### Workarounds

- `sudo nixos-rebuild switch --flake .#host --no-reexec` — stay on the running system's nixos-rebuild (nix 2.34.9, which has no such migration); the daemon is restarted as 2.35.6 during activation and applies the migration itself, with no long-lived client attached at that moment.
- `sudo NIX_REMOTE=daemon nixos-rebuild switch ...` — the re-exec'd client goes through the daemon and never opens the local store. (Verified the 2.35.6 client works against a 2.34.9 daemon: `path-info`, `find-file`, `nix-env --set`.)
- Stop the long-lived daemon client for the duration (`systemctl stop nix-serve`, restart `nixd`); the blocked switch continues as soon as the lock is released. `nixd` may need `SIGKILL`.

### Suggested fix

- Do not re-exec into the new `nixos-rebuild` until after the switch/activation, or
- apply the store migration deliberately before switching, with a timeout and a message naming the big-lock holder, or
- have root use the daemon (as non-root already does) instead of opening the local store directly.

### Related

- Same deadlock with `nixd` holding the lock: https://github.com/tagawa0525/nixfiles/issues/694
- CA-derivations analogue: https://github.com/NixOS/nix/issues/6666
- Migration commit: https://github.com/NixOS/nix/pull/15439

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598271
