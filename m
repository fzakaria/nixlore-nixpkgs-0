From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-vault: can't unmount vaults because of unwrapped `fusermount`
Date: Fri, 20 Mar 2026 01:38:59 +0000
Message-ID: <501493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501493
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

A mounted vault cannot be unmounted / re-locked using the Plasma Vaults applet.
This is because nixpkgs patches `plasma-vaults` to directly invoke the `fusermount` binary instead of the setuid-wrapped `fusermount` binary in the system `$PATH`.

### Steps to reproduce

1. create a new vault through the GUI
2. try to lock the vault again through the GUI
3. the operation will fail, stating that "an application is currently using the vault" (the error message is a red herring)
4. unmounting through e.g. Dolphin / the wrapped `fusermount[3]` executable works

### Expected behaviour

The vault is unmounted / re-locked, same as would happen with the other avenues of unmounting.

### Screenshots

https://github.com/user-attachments/assets/102c261f-44eb-4664-ab56-4a061146e12b

The applet reports that an application is currently using the vault mountpoint, but this is incorrect; in practice the unwrapped `fusermount` invocation failed with an error similar to:
```
fusermount: failed to unmount /home/<user>/test: Operation not permitted
```
### Relevant log output
```console

```
### Additional context

This can probably be fixed by simply not hardcoding the path for `fusermount`; this then however results in an implicit dependency on `fusermount` being present on the global system `$PATH`.
As such I am not sure what the best way to fix this would be.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.0pre20260202_d4feb74`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`
```
### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501493
