From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: password stack never runs optional modules
Date: Mon, 05 Oct 2026 16:55:58 +0000
Message-ID: <570569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570569
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

currently nixos/modules/security/pam.nix configures the password pam stack with `password sufficient pam_unix.so`:

https://github.com/NixOS/nixpkgs/blob/c51d592ab064e57951e1e4331f5cf255a586da33/nixos/modules/security/pam.nix#L1433-L1447

Which is basically equivalent to `[success=done ...]`. i.e. the following modules are not run. see also: `pam.conf(5)`:

> sufficient
> if such a module succeeds and no prior required module has failed the PAM framework returns success to the application or to the superior PAM stack immediately without calling any further modules in the stack

This affects e.g. oo7's [Password Change Support](https://github.com/linux-credentials/oo7/tree/main/pam#password-change-support) (changing keyring passwords on user password change). setting `config.security.pam.services.passwd.oo7.enable` enables the oo7-pam module in the password stack:

https://github.com/NixOS/nixpkgs/blob/c51d592ab064e57951e1e4331f5cf255a586da33/nixos/modules/security/pam.nix#L1515-L1520

But it is effectively useless because it's always skipped.

### Steps to reproduce

* enable `config.security.pam.services.passwd.oo7.enable`
  * this should affect `gnome_keyring` too but I did not test this personally
* observe that `/etc/pam.d/passwd` contains:

```
password sufficient .../pam_unix.so nullok
password optional .../pam_oo7.so
````

* change user password with `passwd`
* observe that keyring password is never changed

### Expected behaviour

upon successful change of password with `passwd`, oo7-pam should trigger and cause oo7-daemon to change the login keyring's password

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`


### Notify maintainers

@Majiir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570569
