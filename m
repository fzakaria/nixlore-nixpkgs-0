From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch after a Nix bump hangs forever on the store migration when a long-lived daemon client (nix-serve/nixd) is connected
Date: Sun, 06 Dec 2026 10:24:56 +0000
Message-ID: <598271.c7455839768@nixpkgs.nixlore.dev>
In-Reply-To: <598271@nixpkgs.nixlore.dev>
References: <598271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598271#issuecomment-7455839768
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up on the same host: there is a **second, independent trigger**, and neither `--no-reexec` nor `NIX_REMOTE=daemon` avoids it.

After working around the client-side deadlock with `NIX_REMOTE=daemon`, the switch evaluated, built, set the profile (generation 426 -> the new 26.11 system), and started activation. Activation then parked in the same wait:
```
switch-to-configuration switch
└─ install-systemd-boot.sh <new system>
   └─ systemd-boot (python)
      └─ nix-env --list-generations -p /nix/var/nix/profiles/system   <- blocked
```
`/proc/locks` (inode 126877710 = `/nix/var/nix/db/big-lock`):
```
FLOCK  ADVISORY  READ  74318 fe:00:126877710 0 EOF
-> FLOCK ADVISORY WRITE 2087713 fe:00:126877710 0 EOF
```
- `74318` = the daemon worker serving `nix-serve`
- `2087713` = the `nix-env` (nix 2.35.6) run by the bootloader installer

Why this one cannot be worked around with the env var / re-exec: the activation runs in a transient `systemd-run` unit, which does not inherit `NIX_REMOTE` (nixos-rebuild-ng only forwards `LOCALE_ARCHIVE`, `NIXOS_INSTALL_BOOTLOADER`, `NIXOS_NO_CHECK`), and the bootloader installer comes from the *new* system, so it runs the new nix (`/nix/store/ijvvbnzx...-nix-2.35.6/bin/nix-env`) regardless of `--no-reexec`.

The reliable remedy is to let the migration run **once**: stop the long-lived daemon client (e.g. `systemctl stop nix-serve`) or kill the daemon worker holding the read lock. The waiting `nix-env` then applies `20260309-drop-redundant-indexreferrer` (just `drop index if exists IndexReferrer`, harmless for the still-running old daemon), activation continues, and no later client needs the exclusive lock again.

So the workarounds in the report should be read as: `NIX_REMOTE=daemon` / `--no-reexec` avoid the *first* trigger only; the reliable workaround is releasing the lock once so the migration is applied.
