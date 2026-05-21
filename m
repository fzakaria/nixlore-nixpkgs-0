From: "Ardenet" <Ardenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/blueman: blueman-applet user service fails to start due to multiple ExecStart settings
Date: Thu, 21 May 2026 17:03:47 +0000
Message-ID: <522722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522722
X-GitHub-Login: Ardenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When enabling `services.blueman.enable = true`, the `blueman-applet` user service fails to start. Checking the journal logs reveals that systemd refuses to start the service because it has more than one `ExecStart=` setting, which is only allowed for `Type=oneshot` services.

### Steps to reproduce

1. Add `services.blueman.enable = true;` to `configuration.nix`.
2. Rebuild the system and log into a graphical session.
3. Run `journalctl --user -u blueman-applet.service` or check systemd user service status.

### Expected behaviour

The `blueman-applet` service should start successfully without systemd configuration errors.

### Screenshots

_No response_

### Relevant log output

```console
5月 21 22:50:08 Centaurus systemd[1409]: blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
5月 21 22:50:08 Centaurus systemd[1409]: blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
5月 21 22:50:08 Centaurus systemd[1409]: blueman-applet.service: Service has more than one ExecStart= setting, which is only allowed for Type=oneshot services. Refusing.
5月 21 22:50:08 Centaurus systemd[1409]: blueman-applet.service: Cannot add dependency job, ignoring: Unit blueman-applet.service has a bad unit file setting.
```

### Additional context

**Root Cause:**
The `blueman` package already provides an upstream systemd user unit (`systemd.packages = [ pkgs.blueman ]`). However, in `nixos/modules/services/desktops/blueman.nix`, the module overrides `ExecStart` via a drop-in file:

```nix
systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {
  # ...
  serviceConfig = {
    ExecStart = "${pkgs.blueman}/bin/blueman-applet";
    Restart = "on-failure";
  };
};
```

Because it is not a `Type=oneshot service`, systemd requires the existing `ExecStart` to be cleared first with an empty assignment before assigning a new one.

**Proposed Fix:**
Change the `ExecStart` assignment to an array with an empty string as the first element to properly clear the upstream command:

```nix
ExecStart = [ "" "${pkgs.blueman}/bin/blueman-applet" ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers


@2hexed 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/522722
