From: "dwaris" <dwaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pipewire: microphone mute LED remains stuck on due to missing ALSA initialization
Date: Sat, 12 Sep 2026 18:24:56 +0000
Message-ID: <562661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562661
X-GitHub-Login: dwaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On laptops with digital microphones (such as Lenovo ThinkPad T14 / P14s, see NixOS/nixos-hardware#1658), the physical microphone mute button LED is permanently stuck on and never updates when muting/unmuting the microphone.

Other distributions (Arch, Debian, Fedora) do not have this issue because they run ALSA initialization at boot (via `alsa-restore.service`), which links the hardware LED triggers (`platform::micmute` / `audio-micmute`).

On NixOS with `services.pipewire.enable = true`, ALSA initialization is never triggered at boot.

### Steps to reproduce

1. On a ThinkPad T14G2 AMD with:
```nix
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
};
```
2. Toggle mute via the hardware mic mute key (or wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle)
3. LED stays always on

### Expected behaviour

LED to turn on when muted, turn off when unmuted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

### Fix
Adding a one-shot service that runs `alsactl init` once at boot resolves the issue.
```nix
systemd.services.alsa-init = {
    description = "Initialize ALSA sound cards and UCM";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
    SuccessExitStatus = [ 0 99 ];
    ExecStart = "${pkgs.alsa-utils}/bin/alsactl init";
  };
};
```

---

Before opening a PR, I have some questions:
1. **Where should this fix live?**
    - In `nixos/modules/services/desktops/pipewire/pipewire.nix` (conditioned on `services.pipewire.alsa.enable = true`)?
    - Or in the ALSA module?
2. **Regarding `hardware.alsa.enablePersistence`:**
    - It currently executes `alsactl restore -gU`, which disables UCM and prevents the LED from being initialized. Was passing `-U` intentional there?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11.20260910.8ce4ef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/wr3njgpzrbmxfcdys91h0x23i9v12551-source`

### Notify maintainers

@K900 @rnhmjoj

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562661
