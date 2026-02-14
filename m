From: "bpavuk" <bpavuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm: unable to log in
Date: Sat, 14 Feb 2026 16:13:18 +0000
Message-ID: <490431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490431
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I updated my flake and suddenly, Gnome session crashes upon login. Latest NixOS Unstable. Gnome Desktop.

Hyprland *works*, but I have to reboot when I log out. Attaching relevant logs from `journalctl -u display-manager.service`

### Steps to reproduce

- Be a GNOME user or install GNOME as per NixOS Wiki
- Update to the latest NixOS Unstable. Reboot.
- Observe the chaos.

### Expected behaviour

~~GDM should not be drunk~~ I should be able to log into GNOME as usual.

### Screenshots

_No response_

### Relevant log output

```console
лют 14 15:51:22 bpavuk-nixos systemd[1]: Starting Display Manager...
лют 14 15:51:22 bpavuk-nixos systemd[1]: Started Display Manager.
лют 14 15:51:28 bpavuk-nixos gdm-password][2363]: gkr-pam: unable to locate daemon control file
лют 14 15:51:28 bpavuk-nixos gdm-password][2363]: gkr-pam: stashed password to try later in open session
лют 14 15:51:29 bpavuk-nixos gdm-password][2363]: pam_unix(gdm-password:session): session opened for user bpavuk(uid=1000) by (uid=0)
лют 14 15:51:29 bpavuk-nixos gdm-password][2363]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
лют 14 15:51:29 bpavuk-nixos gdm-password][2363]: pam_unix(gdm-password:session): session closed for user bpavuk
лют 14 15:51:29 bpavuk-nixos gdm[1735]: Gdm: GdmDisplay: Session never registered, failing
```

### Additional context

I have not been updating my flake for 25 days, so this error may hide anywhere in the Git tree from today to 25 days ago, which is huge considering the amount of commits Nixpkgs receives.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490431
