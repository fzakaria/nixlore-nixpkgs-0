From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: tailscaled-set does not run on nixos-rebuild switch
Date: Sun, 04 Oct 2026 13:27:42 +0000
Message-ID: <570148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570148
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`tailscaled-set.service` does not run on `nixos-rebuild switch`. A new or changed `services.tailscale.extraSetFlags` has no effect until `tailscaled` restarts or the host reboots

Since #566155, the unit is `wantedBy = [ "tailscaled.service" ]` instead of `multi-user.target`. On switch, `switch-to-configuration` starts new dependencies only through the active targets it restarts. `tailscaled.service` is not a target, and it is not restarted when its own unit does not change. So nothing pulls `tailscaled-set` in

Before #566155, the restart of `multi-user.target` started the inactive oneshot on every switch, so the flags were applied

By the same code path, a change to existing flags is also not applied: the oneshot is inactive after it ran, and `switch-to-configuration` handles a modified unit only when it is active. I did not reproduce this second case, I read it from `switch-to-configuration-ng/src/main.rs`

### Steps to reproduce

1. Run a host with `services.tailscale.enable = true`, connected to a tailnet, with no `extraSetFlags`
2. Add `services.tailscale.extraSetFlags = [ "--ssh" ];`
3. `nixos-rebuild switch`
4. `tailscale debug prefs | grep RunSSH` prints `"RunSSH": false`
5. `journalctl -b -u tailscaled-set` has no entries
6. `systemctl start tailscaled-set` and then step 4 prints `"RunSSH": true`

### Expected behaviour

`nixos-rebuild switch` runs `tailscale set` with the new flags, as it did before #566155

### Relevant log output

```console
$ systemctl status tailscaled-set.service
○ tailscaled-set.service
     Loaded: loaded (/etc/systemd/system/tailscaled-set.service; enabled; preset: ignored)
     Active: inactive (dead)
$ journalctl -b -u tailscaled-set --no-pager
-- No entries --
```

### Additional context

#566155 moved the unit to keep an offline boot from blocking `multi-user.target` on `tailscaled-autoconnect`. A fix must keep that. `tailscaled-set` is ordered after `tailscaled-autoconnect` since #409924, so a plain return to `multi-user.target` brings back the block when `authKeyFile` is set

Tested on nixos-unstable `26.11.20261001.c59305b`. The module on `master` is the same

I found and analyzed this with Claude Code (claude-opus-5-5), which also drafted this report. I reproduced the steps above on my host and reviewed the text

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@martinbaillie @mfrw, and @Kranzes as the author of #566155

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570148
