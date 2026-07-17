From: "HendrikRauh" <HendrikRauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apparmor-utils: aa-remove-unknown wrapper references wrong package for rc.apparmor.functions
Date: Fri, 17 Jul 2026 13:25:36 +0000
Message-ID: <542946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542946
X-GitHub-Login: HendrikRauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`apparmor-utils/package.nix:30` patches `aa-remove-unknown` to reference `rc.apparmor.functions` from `apparmor-parser`:

```nix
substituteInPlace aa-remove-unknown \
  --replace-fail "/lib/apparmor/rc.apparmor.functions" "${apparmor-parser}/lib/apparmor/rc.apparmor.functions"
```

However, `apparmor-parser` does **not** install `rc.apparmor.functions` to its output. The file is only present in the `apparmor-teardown` (formerly `apparmor-init`) package at `${apparmor-teardown}/lib/apparmor/rc.apparmor.functions`.

This causes `aa-remove-unknown` to fail with:
```
line 25: /nix/store/...-apparmor-parser-5.0.0/lib/apparmor/rc.apparmor.functions: No such file or directory
```

## Impact

The NixOS `apparmor.service` uses `aa-remove-unknown` as its `ExecReload` command. On every `nixos-rebuild switch`, the service reload fails:

```
Jul 17 14:41:45 fractal systemd[1]: apparmor.service: Control process exited, code=exited, status=1/FAILURE
Jul 17 14:41:45 fractal systemd[1]: Reload failed for Load AppArmor policies.
```

## Fix

Change the reference from `apparmor-parser` to `apparmor-teardown` in `apparmor-utils/package.nix`:

```nix
substituteInPlace aa-remove-unknown \
  --replace-fail "/lib/apparmor/rc.apparmor.functions" "${apparmor-teardown}/lib/apparmor/rc.apparmor.functions"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542946
