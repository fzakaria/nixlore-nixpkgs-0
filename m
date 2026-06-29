From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit: service config too locked down - breaks yubikey pam integration
Date: Mon, 29 Jun 2026 15:46:37 +0000
Message-ID: <536709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536709
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Previously working on 25.11; yubikey challenge-response as part of pam would be correctly triggered by polkit authentication.

```
  security.pam.yubico = {
    enable = true;
    control = "required";
    mode = "challenge-response";
  };
```

However, with 26.05 this breaks because the polkit service is too tightly locked down:

```
$ systemctl cat polkit-agent-helper@test.service
# /etc/systemd/system/polkit-agent-helper@.service -> /nix/store/km4ds1chfqcdmwfwvwm6k73k6wkwifpm-polkit-127/lib/systemd/system/polkit-agent-helper@.service
[Unit]
Description=Authorization Manager Agent Helper
Documentation=man:polkit(8)

[Service]
Type=oneshot
DeviceAllow=/dev/null rw
DevicePolicy=strict
ExecStart=/nix/store/km4ds1chfqcdmwfwvwm6k73k6wkwifpm-polkit-127/lib/polkit-1/polkit-agent-helper-1 --socket-activated
SuccessExitStatus=2
StandardInput=socket
StandardOutput=socket
LimitMEMLOCK=0
LockPersonality=yes
MemoryDenyWriteExecute=yes
NoNewPrivileges=yes
PrivateDevices=yes
PrivateNetwork=yes
PrivateTmp=yes
ProtectControlGroups=yes
ProtectHome=yes
ProtectKernelModules=yes
ProtectKernelLogs=yes
ProtectKernelTunables=yes
ProtectSystem=strict
ProtectClock=yes
ProtectHostname=yes
RemoveIPC=yes
RestrictAddressFamilies=AF_UNIX
RestrictNamespaces=yes
RestrictRealtime=yes
RestrictSUIDSGID=yes
SystemCallArchitectures=native
SystemCallFilter=@system-service
UMask=0077
```

The following are a problem AIUI:
- PrivateDevices = yes
- DevicePolicy = strict
- ProtectHome = yes (if yubico challenges are stored in ~/.yubico)
- ProtectSystem = strict (if yubico challenges are stored centrally, eg /var/yubico)
- RestrictAddressFamilies=AF_UNIX

These can be fixed by:
```
  systemd.services."polkit-agent-helper@" = {
    serviceConfig = {
      # 1. Disable device isolation to expose the physical USB buses
      PrivateDevices = false;
      DevicePolicy = "auto";
      DeviceAllow = [ "" ]; # Emits "DeviceAllow=" to clear the upstream whitelist

      # 2. Relax filesystem sandboxing to allow reading/writing challenge states
      ProtectHome = false;
      RestrictAddressFamilies = ["AF_UNIX" "AF_NETLINK"]; # might also need INET and INET6 in some cases
    };
  };
```

### Steps to reproduce

Configure your machine to use a yubikey with challenge-response as part of pam:

```
  security.pam.yubico = {
    enable = true;
    control = "required";
    mode = "challenge-response";
  };
```

Then trigger any action as a user that requires elevated permissions and authenticates via polkit. For example, in my case, trying to get a shell on a container will do it: `machinectl shell postgres`

Without my fix, polkit is unable to access the necessary devices or sockets for the yubikey, and authentication fails.

Thankfully, this does not affect normal login, or sudo, because they do not use polkit.

### Expected behaviour

As per 25.11, polkit should be able to contact the yubikey and trigger the challenge-response mechanisms (or others).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.13, NixOS, 26.05 (Yarara), 26.05.3494.714a5f8c4ead`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, nixos-unstable"`
 - channels(matthew): `"android-nixpkgs"`
 - nixpkgs: `/nix/store/crc4rhl4npa1x8fybw8dy8kdwdqj0m64-nixos-26.05/nixos
```

### Notify maintainers

@jtojnar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536709
