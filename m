From: "5UP4F15H" <5UP4F15H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luksroot.nix: `do_open_passphrase` silently truncates binary key files at null bytes
Date: Tue, 26 May 2026 05:39:54 +0000
Message-ID: <524320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524320
X-GitHub-Login: 5UP4F15H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`nixos/modules/system/boot/luksroot.nix` reads LUKS passphrases through shell variable expansion, which silently truncates binary data at the first null byte (`\x00`). This violates the `cryptsetup` contract that [key files can contain arbitrary binary data](https://man7.org/linux/man-pages/man8/cryptsetup.8.html):

> A passphrase stored in a file is called a key file. The only difference between a passphrase and a key file is that a key file can contain binary data.

## The problem

In `do_open_passphrase()` ([line 205](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L205)):

```bash
passphrase=$(cat /crypt-ramfs/passphrase)
```

And then ([line 235](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L235)):

```bash
echo "$passphrase" | ${csopen}
```

While `cat` itself is binary-safe, `$()` (command substitution) stores the result in a **shell variable**, which is a C string — null-terminated by definition. POSIX shells cannot hold `\x00` in variables. Any bytes from the first null onward are silently discarded.

The result: if a LUKS key file written to `/crypt-ramfs/passphrase` contains any null bytes, the key presented to `cryptsetup` is truncated and decryption silently fails. The system hangs at boot waiting for the root device with no error message.

## Impact

For a randomly generated N-byte key, the probability of at least one null byte is:

```
P = 1 - (255/256)^N
```

| Key size | Probability of silent boot failure |
|----------|-------------------------------|
| 32 bytes | 11.8% |
| 64 bytes | 22.1% |
| 256 bytes | 63.3% |

This manifests as an intermittent boot hang that is extremely difficult to diagnose. Any setup that writes a machine-generated binary key to `/crypt-ramfs/passphrase` via `preOpenCommands` (e.g. retrieving a key from a remote KMS or TPM at boot) will hit this non-deterministically.

## Introduced by

Commit [`a9d69a74d6e`](https://github.com/NixOS/nixpkgs/commit/a9d69a74d6edb6bcca29b1189d4bc3b203ecaf25) (2017-09-15) — *"nixos: initrd/luks: change passphrases handling"* — which introduced the `/crypt-ramfs` mechanism to support `reusePassphrases`.

## Suggested fix

When the passphrase originates from a file (written to `/crypt-ramfs/passphrase` by `preOpenCommands` or similar), pass it directly as a key file rather than routing through a shell variable:

```bash
# Instead of:
passphrase=$(cat /crypt-ramfs/passphrase)
echo "$passphrase" | ${csopen}

# Use:
${csopen} --key-file=/crypt-ramfs/passphrase
```

The `reusePassphrases` feature can still work — the file persists in ramfs between devices. Only the shell-variable intermediary needs to be removed for the file-sourced path.

For interactively-typed passphrases (which cannot contain null bytes by nature of terminal input), the current behavior is acceptable.

## Steps to reproduce

1. Generate a random key: `dd if=/dev/urandom bs=32 count=1 of=/tmp/luks-key`
2. Verify it contains a null byte: `grep -cP '\x00' /tmp/luks-key` (must be > 0)
3. Create a LUKS volume with that key as key-file
4. Configure NixOS with `preOpenCommands` that copies the key to `/crypt-ramfs/passphrase`
5. Reboot — the system will hang every time

To see the 12% rate: repeat steps 1-5 with a fresh random key each time.
Alternatively, any key containing a `\x00` byte demonstrates the bug deterministically.

## Metadata

- **NixOS version:** affects all versions since 2017
- **Architecture:** all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524320
