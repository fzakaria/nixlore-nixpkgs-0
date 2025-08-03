From: "z0w13" <z0w13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: `tailscaled-autoconnect.service` prevents `multi-user.target` from reaching "active" state when server errors
Date: Sun, 03 Aug 2025 20:59:33 +0000
Message-ID: <430756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430756
X-GitHub-Login: z0w13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`tailscaled-autoconnect.service` currently runs forever if tailscaled fails to connect.

This prevents `multi-user.target` to ever reach active state as `tailscaled-autoconnect.service` is `wantedBy` `multi-user.target`

In my specific case I ran into an issue where `power-profiles-daemon.service` refused to start because `multi-user.target` never reached active state.

### Steps to reproduce

1. Enable tailscale with an invalid `authKeyFile`
```nix
services.tailscale = {
  enable = true;
  authKeyFile = pkgs.writeText "invalid-authkey.txt" "foobar";
  extraUpFlags = [ "--login-server=https://example.com" ];
};
```
2.  check status of `tailscaled-autoconnect.service` and `multi-user.target`
```bash
> systemctl status tailscaled-autoconnect.service
● tailscaled-autoconnect.service
     Loaded: loaded (/etc/systemd/system/tailscaled-autoconnect.service; enabled; preset: ignored)
     Active: activating (start) since Mon 2025-08-04 01:00:24 CEST; 1h 58min left
        Job: 108
 Invocation: f52b1e4eda9b4a3d9ff13b7b47a855ba
   Main PID: 2844 (tailscaled-auto)
         IP: 0B in, 0B out
         IO: 64K read, 0B written
      Tasks: 9 (limit: 76170)
     Memory: 3.7M (peak: 5.3M)
        CPU: 32ms
     CGroup: /system.slice/tailscaled-autoconnect.service
             ├─2844 /nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/bash /nix/store/rmf6hp46y0hj61ckigxxpzl7ysrc8l1z-unit-script-tailscaled-autoconne>
             └─2877 /nix/store/xdqdr208nmr26a0wpbm7p9qb5db3s5xb-tailscale-1.82.5/bin/tailscale up --auth-key foobar --login-server=https://example.com

Aug 04 01:00:24 hostname systemd[1]: Starting tailscaled-autoconnect.service...

> systemctl status multi-user.target
○ multi-user.target - Multi-User System
     Loaded: loaded (/etc/systemd/system/multi-user.target; linked; preset: ignored)
    Drop-In: /nix/store/frbsyy3glx59y8w21c9x02fnaham7mpk-system-units/multi-user.target.d
             └─overrides.conf
     Active: inactive (dead)
        Job: 2
       Docs: man:systemd.special(7)
```


### Expected behaviour

tailscaled-autoconnect does not prevent multi-user.target from reaching "active" state indefinitely


### Additional context

This does only occur in specific circumstances (like the configured server returning a 404 error) but it is quite unexpected nonetheless.

Additionally for my own system I've solved the issue by adding
```nix
# timeout autoconnect after 10 seconds so we don't hold up all of "multi-user.target"
systemd.services.tailscaled-autoconnect.serviceConfig.TimeoutStartSec = "10s";
```
but I'm unsure whether this would be the desired solution

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250703.7a732ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/yhvvk386srxffsd7369j28lkfaav1bwp-source`
```

### Notify maintainers

@martinbaillie 
@mfrw 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430756
