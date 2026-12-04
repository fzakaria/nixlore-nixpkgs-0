From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recon: cannot launch using desktop entry
Date: Fri, 04 Dec 2026 22:26:05 +0000
Message-ID: <597699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597699
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Recon cannot be launched using the desktop entry because the `exec` line refers to the executable as `recon` but the actual binary is called `ReCon`.

### Steps to reproduce

1. Using a version of nixpkgs such as c555305170f8bdcc9d420912c04cdf3d6d61d08c, add `pkgs.recon` to `environment.systemPackages` and rebuild/switch.
2. Observe that `/nix/store/kp88blbxin35pxw72pvcbpi5ldv5adlx-recon-1.1.3/share/applications/recon.desktop` contains `Exec=recon %u`, corresponding to https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/pkgs/by-name/re/recon/package.nix#L37
3. Observe that `/nix/store/kp88blbxin35pxw72pvcbpi5ldv5adlx-recon-1.1.3/bin/` does not contain a binary named `recon`, instead `ReCon` (note the case).
4. Attempt to launch the program using something which uses the desktop entry, for instance `pkgs.dex`, and find that it fails as `recon` cannot be found.

### Minimal reproducer

```nix

```

### Expected behaviour

ReCon can be launched using the desktop entry.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

At present I'm overriding the package to replace the exec with `ReCon %u`, which works.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-zen1-2-zen, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/seercat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ii0lk8zs0fglgj2vmv3g0yl0cvmay6a6-lix-2.95.4/share`
 - nixpkgs: `not found`

### Notify maintainers

@bddvlpr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597699
