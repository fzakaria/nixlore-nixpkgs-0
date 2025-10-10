From: "themg95" <themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/swapDevices: swapon cannot find mkswap
Date: Fri, 10 Oct 2025 18:23:10 +0000
Message-ID: <450749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450749
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating my system to the latest master branch, I started getting this error when rebuilding my system, and on reboot. I suspect that #447030 might be the culprit since I'm using btrfs.


```
Oct 10 21:13:41 nixos systemd[1]: Activating swap /swapfile...
Oct 10 21:13:41 nixos swapon[25195]: swapon: /swapfile: swap format pagesize does not match.
Oct 10 21:13:41 nixos swapon[25195]: swapon: /swapfile: reinitializing the swap.
Oct 10 21:13:41 nixos swapon[25200]: swapon: failed to execute mkswap: No such file or directory
Oct 10 21:13:41 nixos systemd[1]: swapfile.swap: Swap process exited, code=exited, status=255/EXCEPTION
Oct 10 21:13:41 nixos systemd[1]: swapfile.swap: Failed with result 'exit-code'.
Oct 10 21:13:41 nixos systemd[1]: Failed to activate swap /swapfile.
```

I apologize if I'm doing something wrong while creating this issue

### Steps to reproduce

Create a swapfile with the `swapDevices.*.size` option while on the master branch. (And maybe also while using btrfs?)

### Expected behaviour

The mkswap command should be available to swapon

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20251010.08a503f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/afhfh20fxlrlzcxicm9y6i001b8kw398-source`

### Notify maintainers

No maintainers listed

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450749
