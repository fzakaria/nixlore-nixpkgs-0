From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: Fails to start with immutable /etc
Date: Mon, 08 Jun 2026 02:37:47 +0000
Message-ID: <529361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529361
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When using immutable /etc, /etc/group is a symlink to /var/lib/nixos/group (or another path outside /etc). Since the underlying file is not underneath a path accessible to the wpa_supplicant process, it fails to look up the control interface group, and thus fails to start.

### Steps to reproduce

Build a system with the following options:
```nix
networking.wireless.enable = true;
networking.wireless.userControlled = true;
services.userborn.enable = true;
system.etc.overlay.enable = true;
system.etc.overlay.mutable = false;
```
(systemd-sysusers can be enabled instead of userborn.)

### Expected behaviour

The wpa_supplicant service starts successfully at boot.

### Screenshots

_No response_

### Relevant log output

```console
2026-06-07 20:53:58.909310000 Adding interface wlan0
2026-06-07 20:53:58.920811000 Successfully initialized wpa_supplicant
2026-06-07 20:53:59.018559000 CTRL: Invalid group 'wpa_supplicant'
2026-06-07 20:53:59.019065000 Failed to initialize control interface '/run/wpa_supplicant/control'. You may have another wpa_supplicant process already running or the file was left by an unclean termination of wpa_supplicant in which case you will need to manually remove this file before starting wpa_supplicant again.
2026-06-07 20:53:59.025355000 wlan0: CTRL-EVENT-DSCP-POLICY clear_all
2026-06-07 20:53:59.072923000 wlan0: CTRL-EVENT-DSCP-POLICY clear_all
2026-06-07 20:53:59.073516000 nl80211: deinit ifname=wlan0 disabled_11b_rates=0
```

### Additional context

I am using the following fix:
```nix
systemd.services.wpa_supplicant.serviceConfig.BindReadOnlyPaths = [ "/var/lib/nixos" ];
```

This may make sense to apply only if /etc is immutable. Note that systemd-sysusers always uses the same path but userborn provides the option `services.userborn.passwordFilesLocation`.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05.20260603.6b31628`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`

### Notify maintainers

@rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529361
