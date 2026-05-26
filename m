From: "5UP4F15H" <5UP4F15H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/luks: use --key-file for file-sourced binary passphrases to avoid null-byte truncation as they are currently treated like strings only
Date: Tue, 26 May 2026 06:07:56 +0000
Message-ID: <524327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524327
X-GitHub-Login: 5UP4F15H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  fix(luksroot): use --key-file for file-sourced passphrases to avoid null-byte truncation

  Fixes https://github.com/NixOS/nixpkgs/issues/524320

  `do_open_passphrase()` reads `/crypt-ramfs/passphrase` into a shell variable:

  ```bash
  passphrase=$(cat /crypt-ramfs/passphrase)
  echo "$passphrase" | ${csopen}

  POSIX shell variables are C strings — they cannot hold \x00. If the file contains binary data (common with machine-generated
  keys from a KMS or TPM written via preOpenCommands), the key is silently truncated at the first null byte. cryptsetup then
  receives a wrong key, fails to open the slot, and the system hangs at boot with no error.

  For a 32-byte random key: P(at least one null) = 1 - (255/256)^32 ≈ 11.8%, making this an intermittent boot failure.

  This change uses --key-file=/crypt-ramfs/passphrase when the passphrase originates from a file (binary-safe, reads via read()
  syscall). The shell-variable path is preserved for interactively-typed passphrases, which cannot contain null bytes by nature of
   terminal input. The reusePassphrases feature is unaffected — the file persists in ramfs between devices regardless of how it is
   consumed.

  Things done

  - Built on platform:
    - x86_64-linux
    - aarch64-linux
    - x86_64-darwin
    - aarch64-darwin
  - Tested, as applicable:
    - [NixOS tests] in [nixos/tests] — verified with a NixOS VM test using a binary LUKS key containing null bytes; system boots
  reliably after fix.
    - [Package tests] at passthru.tests.
    - Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
  - Tested basic functionality of all binary files, usually in ./result/bin/.
  - Nixpkgs Release Notes
    - Package update: when the change is major or breaking.
  - NixOS Release Notes
    - Module addition: when adding a new NixOS module.
    - Module update: when the change is significant.
  - Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
  - Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524327
base-commit: e4f7995bc4fbc2537c64ed9558ba33c895777606
