From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: override.config.php still garbage collected
Date: Thu, 18 Dec 2025 06:36:12 +0000
Message-ID: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Despite the efforts in #169733, it seems like my configuration is still garbage collected.
I don't get any errors regarding ownership, `systemd-tmpfiles --create` works fine each time I run it as root (when the issue  happens), and the permissions seems to be just fine.

```
> ls -al /media/nextcloud
total 26
drwxr-xr-x  4 nextcloud nextcloud  4 Mar 27  2022 .
drwxr-xr-x  9 root      root       9 Sep 14 11:58 ..
drwxr-x---  2 nextcloud nextcloud  5 Dec 18 06:20 config
drwxr-x--- 12 nextcloud nextcloud 16 Nov  6  2024 data
```

The parent `/media` is owned by `root:root`, `/media/nextcloud` is owned by `nextcloud:nextcloud`, and the configuration directory is as well. Here is how the config folder looks.

```
> ls -al /media/nextcloud/config
total 15
drwxr-x--- 2 nextcloud nextcloud    5 Dec 18 06:20 .
drwxr-xr-x 4 nextcloud nextcloud    4 Mar 27  2022 ..
-rw-r----- 1 nextcloud nextcloud 2333 Dec 18 06:20 config.php
-rw-r--r-- 1 nextcloud nextcloud    2 Nov  1 10:27 mimetypemapping.json
lrwxrwxrwx 1 root      root        64 Dec 18 06:20 override.config.php -> /nix/store/b24bbp4xyrbfhq2rybyak455nj0f9sc7-nextcloud-config.php
```

Yet `override.config.php` is still garbage collected. The only thing I can think of, is that something funky is happening because `/media/nextcloud` is mounted.

```
> df -h | grep -i nextcloud
rbackup/nextcloud                       2,1T  326G  1,8T  16% /media/nextcloud
```

I have other servers where it just works, but I can't really figure out why. 

### Steps to reproduce

Setup Nextcloud, wait some days, observe the config file be GC'ed. 

### Expected behaviour

That the config file does not get GC'ed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eyjhb/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eyjhb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eyjhb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eyjhb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/3akz6qzfhq20j23ixvc5bjsj22xall5b-pkgs-unstable-patched

### Notify maintainers

@bachp @britter @dotlambda @Ma27 @provokateurin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471903
