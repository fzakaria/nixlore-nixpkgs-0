From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wmctrl
Date: Thu, 11 Sep 2025 11:53:13 +0000
Message-ID: <442020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442020
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

1) Delete the tarball if you already have it in your cache, `nix-store --delete /nix/store/z3z1zhr59q42l07hdqnvfnnhvhzzs53w-wmctrl-1.07.tar.gz`
2) `nix-build -A wmctrl --option substitute false --check`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nix-build -A wmctrl --option substitute false --check                                        
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
building '/nix/store/whgg3qip1jg6pj319p6iaqzmz2j1dy16-wmctrl-1.07.tar.gz.drv'...

trying https://sites.google.com/site/tstyblo/wmctrl/wmctrl-1.07.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   646  100   646    0     0   2356      0 --:--:-- --:--:-- --:--:--  2356
100  581k    0  581k    0     0  1589k      0 --:--:-- --:--:-- --:--:-- 1589k
error: hash mismatch in fixed-output derivation '/nix/store/whgg3qip1jg6pj319p6iaqzmz2j1dy16-wmctrl-1.07.tar.gz.drv':
        likely URL: https://sites.google.com/site/tstyblo/wmctrl/wmctrl-1.07.tar.gz
         specified: sha256-14oe/bYvGGdCmK0DnFy9se226OFJuzqOOgGkdQqjzKk=
            got:    sha256-uhc5SSyD/zcJDWhf6tA/W6FXeXvSPnZhuojjKWDkMXc=
error: 1 dependencies of derivation '/nix/store/jk8mbcqr0bh1hcmy9s37qc5q2xzs5dj0-wmctrl-1.07.drv' failed to build
```

### Additional context

The upstream tarball is gone, you get presented with a google login page now. As per [the source](https://github.com/NixOS/nixpkgs/blob/df9468323ac4ff6715a872f47ce793a19e2fb5ab/pkgs/by-name/wm/wmctrl/package.nix#L17) the semi-official mirror is also gone.

The package builds fine if you pull the tarball from cache.nixos.org, but I think we should host a code mirror ourselves. Maybe @Anton-Latukha as the package maintainer is interested in this? Otherwise, I don't mind creating a mirror in my account and co-maintaining this package (maybe pulling some [patches from debian](https://sources.debian.org/patches/wmctrl/1.07+git20240228.1105759-1/), which uses https://github.com/Conservatory/wmctrl as the upstream).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.05 (Warbler), 25.05.20250831.b4c2c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/dgrig/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/dgrig/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/dgrig/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dgrig/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xi8y45x9kkc60ag22bzd1d523wmcr3s3-lix-2.91.3/share`
 - nixpkgs: `/nix/store/cz4wwkxa82ssmg75z43xx0wy44xx68hp-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442020
