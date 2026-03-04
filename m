From: "night-kat" <night-kat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sabnzbd: configuration options get written twice, or not at all
Date: Wed, 04 Mar 2026 14:19:14 +0000
Message-ID: <496574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496574
X-GitHub-Login: night-kat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

First i would like to say, that i am unsure if this is user error or not. I do not wish to waste the time of maintainers. I asked on the discord about this, but i exhausted those resources i think.

Sabnzbd has very inconsistent configuration. I have found that some options get written to `/var/lib/sabnzbd/sabnzbd.ini` twice. for example these options:
```nix
services.sabnzbd.settings = {
        download_dir = "~/usenet/unvollständig";
        # directory for completed downloads
        complete_dir = "~/usenet/vollständig";
        admin_dir = "admin";
        # directory that will be scanned for nzb files
        dirscan_dir = "~/usenet/nzb files";
```
resuls in these options being written, but the default options still being in lines after that in `/var/lib/sabnzbbd`.

It is also really hard to find out how to configure it with secrets using sops-nix. I have tried many things, changing the syntax in `secrets.yaml` file, writing them in ini format and putting that secret into 
```nix
    services.sabnzbd.secretFiles = [
        config.sops.secrets."easyusenet/login_credentials".path
      ];
```
with no trace of the login credentials found in the resulting config file.
I could still not manage to make it work with secrets.

The names of usenet servers also get applied to the configuration and are visible in the browser interface

### Steps to reproduce

+ Install sabnzbd, unzip with `environment.Systempackages`, `unrar` as unfree package(required for sabnzbd)
+ use `services.sabnzbd.settings` to reconfigure values like `download_dir`, `dirscan_dir` or server settings
+ download_dir will result in 2 of equally named options in the generated configuration file, one with the configured setting and one with the default setting
+ server names will also appear in the web interface, as will other server settings like priority, connections

### Expected behaviour

+ I would expect for the configuration options to be only written once, with the values i specified, and being able to pass secrets to sabnzbd

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nightcat@nightcat ~> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info
copying path '/nix/store/niqdd7rqnk92r6kmvnmhnvz0r60x10jc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nightcat/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nightcat/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nightcat/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nightcat/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/home/nightcat/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@jojosch 
@adamcstephens 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496574
