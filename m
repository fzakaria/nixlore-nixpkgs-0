From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tuned: switch does not restart tuned or tuned-ppd when their configuration changes
Date: Mon, 07 Dec 2026 11:39:59 +0000
Message-ID: <598725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598725
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`tuned-ppd` reads `/etc/tuned/ppd.conf` only at start. The `services.tuned`
module writes this file from `services.tuned.ppdSettings`, but it does not set
`restartTriggers` on `tuned-ppd.service`. The unit file comes from the package
and does not change, so `switch-to-configuration` does not restart the service
when only `ppd.conf` changes.

Result: after `nixos-rebuild switch`, `tuned-ppd` keeps the old mapping. An
invalid mapping is not detected at switch time. It fails at the next restart
or boot, and the profile switcher stops working.

### Steps to reproduce

1. Enable `services.tuned.enable = true;` and `services.tuned.ppdSupport = true;` and switch.
2. Change the mapping so that two PPD profiles use the same TuneD profile on
   battery, for example:
   ```nix
   services.tuned.ppdSettings = {
     main.default = "balanced";
     battery.balanced = "balanced-battery";
     profiles = {
       balanced = "balanced";
       performance = "throughput-performance";
       power-saver = "balanced-battery";
     };
   };
   ```
3. Switch. The switch succeeds and `tuned-ppd.service` is not restarted
   (`systemctl show tuned-ppd -p ActiveEnterTimestamp` is unchanged).
4. Run `systemctl restart tuned-ppd`. It fails:
   `tuned.exceptions.TunedException: Duplicate profile mapping in the configuration file '/etc/tuned/ppd.conf'`

A valid change has the same problem: the new mapping is not used until a
restart or reboot.

### Expected behavior

`switch-to-configuration` restarts `tuned-ppd` when `ppd.conf` changes, so the
new mapping is used at once and an invalid mapping fails during the switch.

### Workaround

```nix
systemd.services.tuned-ppd.restartTriggers = [
  config.environment.etc."tuned/ppd.conf".source
];
```

### Additional context

`tuned.service` has the same gap. It reads `/etc/tuned/tuned-main.conf` and
the profiles at start, and the module does not set `restartTriggers` on it.

Confirmed in a NixOS VM test on current master (725b2bdc8f): after a switch
that changes only `services.tuned.settings.dynamic_tuning` and
`services.tuned.ppdSettings`, the `InvocationID` of both `tuned.service` and
`tuned-ppd.service` is unchanged.

### System metadata

- NixOS unstable, nixpkgs c555305 (2026-12-01); reproduced on master 725b2bdc8f
- tuned 2.28.0

### Notify maintainers

@getchoo

---

Add a :+1: reaction to issues you find important.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598725
