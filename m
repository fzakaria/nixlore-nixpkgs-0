From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/{etc-overlay, avahi}: avahi does not start under immutable /etc
Date: Thu, 09 Jul 2026 00:31:40 +0000
Message-ID: <539763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539763
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Avahi seems to insist on `/etc/avahi` and `/etc/avahi/services` being present for it to successfully start. If they are not it will try to create them. This of course fails on a system with an immutable `/etc`, namely a system with `system.etc.overlay.enable = true;` and `system.etc.overlay.mutable = false;`.

Making sure these two exist in the immutable `/etc` via
```nix
{
  environment.etc = {
    "avahi/services/.keep".text = "";
  };
}
```
seems to get it starting but I do not know Avahi well enough (or have any mDNS hardware to properly test with) to know if an immutable `/etc/avahi` further breaks any functionality.

This is somewhat further complicated by the fact that if Avahi truly does need `/etc/avahi` to be mutable then a solution would nee to account for declaratively created services files from `services.avahi.extraServiceFiles`. Avahi does not to my knowledge have a way to specify a different place to look for services files.

### Steps to reproduce

1. Make a NixOS system with
```nix
{
  system.etc.overlay = {
    enable = true;
    mutable = false;
  };
  services.avahi.enable = true;
}
```
2. boot
3. `systemctl status avahi-daemon.service` will show that avahi failed to start with error logs that include `avahi-daemon.service: Failed to set up special execution directory in /etc: Read-only file system`

### Expected behaviour

Ideally Avahi would start and work normally even with an immutable `/etc`.

### Screenshots

_No response_

### Relevant log output

```console
systemd[1]: Starting Avahi mDNS/DNS-SD Stack...
(avahi-daemon)[829]: avahi-daemon.service: Failed to set up special execution directory in /etc: Read-only file system
(avahi-daemon)[829]: avahi-daemon.service: Failed at step CONFIGURATION_DIRECTORY spawning /nix/store/739zqr9vbg3vqgzil037h18azafdbzd0-avahi-0.8/sbin/avahi-daemon: Read-only file system
systemd[1]: avahi-daemon.service: Main process exited, code=exited, status=241/CONFIGURATION_DIRECTORY
systemd[1]: avahi-daemon.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Avahi mDNS/DNS-SD Stack.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers


@nikstur 
(From what I can see you are the overlay etc maintainer though I'm not 100% sure. Sorry for the inconvenience if not!)
(I can't seem to find a particular maintainer for the Avahi module)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/539763
