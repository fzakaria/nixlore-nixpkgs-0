From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ntfs3g: unable to mount with kernel ntfs driver
Date: Tue, 23 Jun 2026 15:20:27 +0000
Message-ID: <534620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534620
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I would like to try out the updated ntfs kernel driver that shipped with kernel 7.1. A few packages on my system have ntfs3g as a dependency, but the ntfs3g driver always overrides the ntfs kernel because of the [symlink in its postInstall](https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/by-name/nt/ntfs3g/package.nix#L81).

I think there should be a toggle to choose whether to override the kernel ntfs driver or not

### Steps to reproduce

1. Install ntfs3g or gparted
2. mount an ntfs drive with the ntfs filesystem `sudo mount -t ntfs /dev/sda1 /home/username/Mount/testdrive`
or
```
fileSystems = {
        "/home/username/Mount/testdrive" = {
          device = "UUID=1EE01CECE01CCBC1";
          fsType = "ntfs";
          options = [
            "defaults"
            "nofail"
            "x-systemd.device-timeout=2"
          ];
        };
};
```
3. The drive is mounted with ntfs-3g and not ntfs
4. `readlink -f $( which mount.ntfs )` returns ntfs3g

### Expected behaviour

1. Install ntfs3g
2. mount a drive with `ntfs` filesystem type
3. the drive is mounted with the kernel ntfs driver

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260623.9e09bc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9jngf4wccj7czdx2bg2rgkycl3qgsyhh-source`

### Notify maintainers

@ryand56 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534620
