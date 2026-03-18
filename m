From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: set strict error handling in installer script
Date: Wed, 18 Mar 2026 21:28:38 +0000
Message-ID: <501155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501155
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if `boot.loader.systemd-boot.extraInstallCommands` was non-empty, errors from `systemdBootBuilder` would be ignored. If `/boot` was too small to install every boot entry, the `OSError: [Errno 28] No space left on device:` python error would be present in stdout/stdeer but the return code would still indicate success. 

## Things done

Manually tested on x86 hardware, `switch-to-configuration boot` now exists with non-zero exit code and `Failed to install bootloader` message if any failures occur in `install-systemd-boot.sh`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501155
base-commit: 82690ff5edd0dfa58956c6de6efe99ae56acf37e
