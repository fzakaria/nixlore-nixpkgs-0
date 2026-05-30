From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Sat, 30 May 2026 11:04:51 +0000
Message-ID: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I get a weird warning of not applying an UID change of the users `gdm-greeter-N`:

```
# nixos-rebuild test
building the system configuration...
Checking switch inhibitors... done
stopping the following units: accounts-daemon.service, systemd-tmpfiles-resetup.service
activating the configuration...
warning: not applying UID change of user ‘gdm-greeter-2’ (60580 -> 60579) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-3’ (60581 -> 60580) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-4’ (60582 -> 60581) in /etc/passwd
removing user ‘gdm-greeter-1’
setting up /etc...
reloading user units for johannes...
reloading the following user units: dbus-broker.service
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, systemd-tmpfiles-resetup.service
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/p2zz15dcghcx66s92rw064mdjmrl9bh7-nixos-system-johannes-pc-26.05.20260523.64c08a7
```

To track the warning down I have performed a `git bisect` of my configuration and the issue was introduced by [this bad 'nix flake update' commit](https://github.com/Borgvall/nixos/commit/09e706fdf85be936eebfe9308a674f0f8a9cde4b). 

The bug was probably introduced by commit 3fb5cf873d8eab026954ca596e4e662fb96efbd8.

### Steps to reproduce

1. Switch to nixpkgs revision 29916453413845e54a65b8a1cf996842300cd299
2. Enable GDM and run `nixos-rebuild`
3. Switch to nixpkgs revision 64c08a7ca051951c8eae34e3e3cb1e202fe36786
4. `nixos-rebuild` prints a warning about unapplied UID changes of gdm-greetrer-N users

### Expected behaviour

Updating shall not (try to) change the UID of users created by the GDM module.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers


@bobby285271 @dasj19 @hedning @jtojnar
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
GitHub: https://github.com/NixOS/nixpkgs/issues/525919
