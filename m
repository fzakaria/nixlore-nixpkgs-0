From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/calibre-web: breaks when separate calibre-web database and book files
Date: Tue, 24 Mar 2026 20:19:02 +0000
Message-ID: <503147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503147
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When having `config_calibre_split` and `config_calibre_split_dir` set (via gui or otherwise), the current module breaks due to this path not being in the `ReadWritePaths` of the systemd service.

### Steps to reproduce

Specify for example in the web gui a different path for the book files and when uploading a new book it will get an error due to `Read-Only filesystem`

### Expected behaviour

The module should allow to specify a split config dir and add it to the readwritepaths

### Screenshots

_No response_

### Relevant log output
```console
mar 24 21:03:46 servetek calibre-web[4576]: Traceback (most recent call last):
mar 24 21:03:46 servetek calibre-web[4576]:   File "/nix/store/zwdz23qnm90qwx1jyz6209dq8jb4lqwr-calibre-web-0.6.26-unstable-2026-03-01/lib/python3.13/site-packages/calibreweb/cps/helper.py", line 535, in move_files_on_change
mar 24 21:03:46 servetek calibre-web[4576]:     os.makedirs(new_path)
mar 24 21:03:46 servetek calibre-web[4576]:     ~~~~~~~~~~~^^^^^^^^^^
mar 24 21:03:46 servetek calibre-web[4576]:   File "<frozen os>", line 228, in makedirs
mar 24 21:03:46 servetek calibre-web[4576]: OSError: [Errno 30] Read-only file system: ...

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jocelyn/.config/nix/nix.conf:/nix/store/y7wrdckjnzmgbmpn4zawzdh713fpv1p1-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jocelyn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jocelyn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jocelyn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x85phs4q3mz781kfra3vb5k1kdrhvyj7-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - channels(jocelyn): `""`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@pborzenkov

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503147
