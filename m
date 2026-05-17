From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beesd: systemd unit may fail on nixos-reconfigure when currently unmounted
Date: Sun, 17 May 2026 10:57:52 +0000
Message-ID: <521221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521221
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When the disk is currently unavailable (e.g. because the luks volume it is inside of is currently not mounted) the unit fails and causes nixos-rebuild to fail as well.

My suggestion would be to add `After=dev-disk-by\x2duuid-****.device` to the systemd unit so that a start of it is not even attempted without the correct disk being present.

### Steps to reproduce

1. Create a LUKS2 volume
2. Create a btrfs volume inside it
3. configure a beesd service for it `service.beesd.filesystems = {...}` with `spec = "UUID=...";`
4. Unmount the btrfs volume
5. Close the LUKS2 volume
6. Run `nixos-rebuild switch` to take the configuration active.

### Expected behaviour

It not failing OR having the correct dependency and being able to mount the volumes (later doesn't work if volume can't be automounted, like e.g. when it has a password configured or needs a 2fa device/push-button confirmation or similar)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This limitation can be worked around by manually specifying:

```
systemd.services."beesd@2220c095-dae0-41f1-a8e3-757e00eb26de".after = [
  "dev-disk-by\\x2duuid-2220c095\\x2ddae0\\x2d41f1\\x2da8e3\\x2d757e00eb26de.device"
];
systemd.services."beesd@2220c095-dae0-41f1-a8e3-757e00eb26de".bindsTo = [
  "dev-disk-by\\x2duuid-2220c095\\x2ddae0\\x2d41f1\\x2da8e3\\x2d757e00eb26de.device"
];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6, NixOS, 25.11 (Xantusia), 25.11.10830.d7a713c0b7e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-25.05-25.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/hgdvk97xaahxgmxjb3h8svx9zrmn508c-nixos-25.11/nixos`

### Notify maintainers

@charles-dyfis-net 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521221
