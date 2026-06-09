From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vvvvvv
Date: Tue, 09 Jun 2026 03:41:55 +0000
Message-ID: <529759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529759
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Simply run `NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#vvvvvv` to observe this failure

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
structuredAttrs is enabled

trying https://thelettervsixtim.es/makeandplay/data.zip
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 415
Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 415
Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 415
Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.

  0      0   0      0   0      0      0      0                              0
curl: (22) The requested URL returned error: 415
error: cannot download data.zip from any mirror
```
### Additional context

It seems that the source for asset data is now protected by some sort of Javascript challenge:

https://github.com/user-attachments/assets/1ca651be-0279-42dd-8a5e-7806cbd94872

Waiting on this page successfully downloads the assets, but `curl`'ing the page returns:
```
<html>
<head><title>415 Unsupported Media Type</title></head>
<body>
<center><h1>415 Unsupported Media Type</h1></center>
<hr><center>openresty/1.29.2.3</center>
</body>
</html>
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20260606.a799d3e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiyo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiyo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiyo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiyo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/h0z6l2dpazrqiai1mnycrrvbafjqmpdm-lix-2.94.2/share`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`

### Notify maintainers

No maintainers listed on package

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529759
