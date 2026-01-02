From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/autoUpgrade: skip for containers
Date: Fri, 02 Jan 2026 18:39:19 +0000
Message-ID: <476326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476326
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to the auto-upgrade module [accidentally broke](https://github.com/NixOS/nixpkgs/pull/473282#discussion_r2658089305) NixOS containers - evaluating them (e.g. `nix-build -A nixosTests.containers-ip` on master) fails with:

```
       error: attribute 'initialRamdisk' missing
       at /home/pwy/x/nixpkgs/nixos/modules/tasks/auto-upgrade.nix:226:11:
          225|         autoUpgrade.rebootTriggers = [
          226|           config.system.build.initialRamdisk
             |           ^
          227|           config.system.build.kernel
```

Considering that the auto-upgrade module doesn't make sense for containers (as they can't update themselves, I think?), IMO the best way forward is to just guard the module on `!config.boot.isContainer`, with an extra assertion you can see in the diff.

Closes https://github.com/NixOS/nixpkgs/issues/476303.

cc @r-vdp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476326
base-commit: 7ea2eb1fcb02c2b9d9da393098fa6f3b812295f1
