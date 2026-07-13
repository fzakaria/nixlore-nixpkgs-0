From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: add optional BrlAPI support
Date: Mon, 13 Jul 2026 09:36:36 +0000
Message-ID: <541371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541371
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Expose QEMU's BrlAPI support through the `brlttySupport` package argument and enable it by default.

This follows the existing packaging approach for most other QEMU features in nixpkgs while still allowing users to disable BrlAPI support if needed:

```nix
pkgs.qemu.override {
  brlttySupport = false;
}
```

When enabled, BRLTTY is added to QEMU's build inputs and QEMU is configured with `--enable-brlapi`.

## Testing

* Built the default QEMU package successfully.
* Confirmed that the `braille` character backend is available with `qemu-system-x86_64 -chardev help`.
* Tested the resulting build successfully on NixOS with BRLTTY and a real Braille display.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541371
base-commit: 153dc57d1662773d05bda2a4ed5b86c27ddb51d2
