From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sddm: pam_zfs_key not rendered for SDDM after structured PAM conversion
Date: Fri, 01 May 2026 07:12:19 +0000
Message-ID: <515321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515321
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

pam_zfs no longer trigger by sddm after recent changes -> https://github.com/NixOS/nixpkgs/pull/420889

### Steps to reproduce

I have security.pam.zfs.enable = true;

before this change, sddm unlocks my encrypted zfs home

after this change, sddm does not

### Expected behaviour

SDDM login triggers pam_zfs_key, and the encrypted ZFS home dataset is unlocked/mounted.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

LLM's summary about configuration
On the affected configuration:

security.pam.zfs.enable = true
security.pam.services.sddm.zfs = true
security.pam.services.sddm.useDefaultRules = false
security.pam.services.login.zfs = true
security.pam.services.login.useDefaultRules = true

But rendered SDDM PAM has no pam_zfs_key.so:

account include login
auth substack login
password substack login
session include login

Meanwhile login does contain pam_zfs_key.so:

auth optional .../pam_zfs_key.so homes=zta/nixos/safe/encrypted
session optional .../pam_zfs_key.so homes=zta/nixos/safe/encrypted

So security.pam.services.sddm.zfs evaluates to true, but appears ineffective because SDDM now has useDefaultRules = false and only delegates to login.

workaround:
```nix
  security.pam.services.sddm.rules.auth.zfs_key = {
    enable = config.security.pam.zfs.enable;
    # sddm has: auth substack login
    # Put this immediately after that, in the parent sddm PAM service.
    order = config.security.pam.services.sddm.rules.auth.login.order + 10;
    control = "optional";
    modulePath = "${config.boot.zfs.package}/lib/security/pam_zfs_key.so";
    settings = {
      homes = config.security.pam.zfs.homes;
      mount_recursively = config.security.pam.zfs.mountRecursively;
    };
  };
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.2-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0sfnc0sixwjnizcchwcl9s6bcv85hmyv-nixpkgs-patched`

### Notify maintainers

@Majiir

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515321
