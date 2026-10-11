From: "idrassi" <idrassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/virtualbox-guest: fix VBoxClient foreground execution
Date: Sun, 11 Oct 2026 06:14:39 +0000
Message-ID: <572712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572712
X-GitHub-Login: idrassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this while getting automatic display resizing working in a NixOS 26.05
guest. The VMSVGA client kept restarting every two seconds, even though its unit appeared to pass `--foreground`.

The `@` prefix on `ExecStart` makes systemd use the next argument as `argv[0]`. With the default settings, that consumes `--foreground`, so VBoxClient forks into the background. With verbose logging enabled, it consumes `--verbose` instead.

Remove `@` so both options reach VBoxClient. The fix applies to every service created by `mkVirtualBoxUserService`.

## Things done

- [x] Evaluated the original and corrected modules on NixOS 26.05 with verbose logging both enabled and disabled. Loaded the generated units into systemd without starting them and inspected the parsed arguments. The original commands lost an option in all eight cases; the corrected commands preserved every option.
- [x] Tested the equivalent `ExecStart` override in the affected VM with Guest Additions 7.2.18. The VMSVGA client stayed running with `NRestarts=0`.

The full VirtualBox test wasn't run. The checks above cover the generated commands and the service behavior observed in the guest.

Please backport this to `release-26.05` after it's merged.

Prepared with assistance from Codex (GPT-6-Astra).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572712
base-commit: cc6ed4817286788102f94523e17ff1eeaca2861c
