From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xrdp: drive redirection fails in VMConnect due to missing fusermount3 when using enhanced session mode
Date: Thu, 23 Jul 2026 08:37:01 +0000
Message-ID: <544807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544807
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

This is almost identical to #542790 (different module though) where ```services.xrdp.enable``` should most likely be defaulting to setting ```programs.fuse.enable``` to ```true```, as without it, xrdp throws a fusermount3 command not found error when trying to enable drive redirection in VMConnect under Hyper-V.

### Steps to reproduce

Enable drive redirection in a Hyper-V guest while using xrdp and check for the command not found error in ```~/.local/share/xrdp/xrdp-chansrv.*.log```.  You also need to actually configure xrdp as [I documented in the wiki](https://wiki.nixos.org/wiki/Remote_Desktop#XRDP_under_Hyper-V_with_enhanced_session_mode) to correctly enable enhanced session mode as the default configuration of the package does not allow for this to work correctly otherwise.

While we're at it, that would probably be a nice thing to fix also if possible via the module system.

### Expected behaviour

```~/thinclient_drives``` should contain any drives set to be redirected via configuring them in VMConnect instead of producing a command not found error.

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`
```

### Notify maintainers

@chvp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544807
