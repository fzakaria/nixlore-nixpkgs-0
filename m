From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd: shutdown hook fails with exit status 1 because /bin/sh is unavailable
Date: Thu, 12 Nov 2026 18:40:20 +0000
Message-ID: <587307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587307
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The fwupd 2.1.9 shutdown hook starts with `#!/bin/sh`. On NixOS, shutdown can unmount `/bin` before executing systemd shutdown hooks. The console then reports that `fwupd.shutdown` failed with exit status 1.

[Upstream hook](https://github.com/fwupd/fwupd/blob/2.1.9/data/fwupd.shutdown.in).
[Nixpkgs package source](https://github.com/NixOS/nixpkgs/blob/d4f25a3e562008648d45bcf2d70bcc7422cad84e/pkgs/by-name/fw/fwupd/package.nix).

### Steps to reproduce

1. Enable `services.fwupd.enable = true;` on NixOS.
2. Build and activate the configuration.
3. Inspect the installed `fwupd.shutdown` hook: its interpreter is `/bin/sh`.
4. Shut down using `systemctl poweroff`.
5. Observe the console message: `fwupd.shutdown` failed with exit status 1.

The shutdown journal records `Unmounted /bin.` before `Shutting down.`. The hook error appears on the console after journald stops.

### Expected behaviour

Patch the installed shutdown hook to use an interpreter in the Nix store that remains available during shutdown.

### Workaround and validation

Replacing only `#!/bin/sh` with `#!${pkgs.runtimeShell}` fixes the shutdown error. The rest of the hook, including firmware activation, is unchanged.

The system build passed. After activating the patched configuration and testing shutdown, the console error no longer appeared.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587307
