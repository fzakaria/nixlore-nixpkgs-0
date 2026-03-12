From: "Charlie-83" <Charlie-83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/logkeys: Service starts before device file is created
Date: Thu, 12 Mar 2026 18:00:52 +0000
Message-ID: <499330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499330
X-GitHub-Login: Charlie-83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The option `services.logkeys.device` allows specifying a device file such as `/dev/input/event15`. However, I find, on boot, `logkeys.service` starts before my device file exists causing the service to fail to start.

### Steps to reproduce
```
services.logkeys.enable = true;
services.logkeys.device = "/dev/input/event<...>";
```
Then reboot.

I suspect this is due to my keyboard being bluetooth. I assume that the device connection needs to occur before the device file is created and that, by this point, the service has already tried, and failed, to start.

### Expected behaviour

The service should not start until the device is available.

### Screenshots

_No response_

### Relevant log output
```console
-- Boot 7c8a8aa5a8d94176bec36dd341f4855d --
Mar 12 17:28:51 charlie-desktop systemd[1]: Starting LogKeys Keylogger Daemon...
Mar 12 17:28:51 charlie-desktop logkeys[862]: /nix/store/a4fn8icwnjr1spprfmskigvz8m77gppj-logkeys-2018-01-22/bin/logkeys: Error opening input event device '/dev/input/event16': No such file or directory
Mar 12 17:28:51 charlie-desktop systemd[1]: logkeys.service: Control process exited, code=exited, status=1/FAILURE
```
### Additional context

I think that this could be considered a feature request depending on how you look at it.

My current solution to this is:
```
systemd.services.logkeys = {
  description = "LogKeys Keylogger Daemon";
  wantedBy = [ "multi-user.target" ];
  after = [ "dev-input-input16.device" ];
  serviceConfig = {
    ExecStart = "${pkgs.logkeys}/bin/logkeys -s -d /dev/input/event16";
    ExecStop = "${pkgs.logkeys}/bin/logkeys -k";
    Type = "forking";
  };
};
```
The key addition is that of `after`. The module could be changed to extract the number from the device path and then use this in the `after` but that is potentially a bit janky. Alternatively, the option could accept a path to the device (same as current behaviour) or a number (adds the `after`).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05.20260310.62dc67a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/8qdril1hgrp7080pvab8af4hmz1i4fpq-source`

### Notify maintainers

@mikoim @offlinehacker (These are the maintainers for the `logkeys` package rather than the module since I couldn't determine who the maintainers of the package are)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499330
