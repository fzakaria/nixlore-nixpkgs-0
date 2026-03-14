From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snbk: findmount uses absolute path to /usr/bin
Date: Sat, 14 Mar 2026 09:32:28 +0000
Message-ID: <499786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499786
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Running the command `snbk list` fails, as snbk tries to execute `/usr/bin/findmnt`. The findmnt command itself is installed in the system profile and works.

### Steps to reproduce

1. Install `snapper`
2. Create a working `snbk` and `snapper` config ([Link to NixOS module](https://codeberg.org/libewa/nixconfig/src/commit/b23f2cd16649c9c96233786a6ecd153022df8705/system/snapper.nix))
3. Attach the external backup drive
4. Run `snbk list`
5. Observe the command failing

### Expected behaviour

`snbk list` should list available backup configurations

### Screenshots

https://github.com/user-attachments/assets/b3837c3f-7368-4627-9128-89154ddf4141

### Relevant log output
```console
╭─linus@stickerbox ~ 
╰─$ snbk list
Sa 14 Mär 2026 10:30:03 CET <3> SystemCmd.cc(doWait):238 command "/usr/bin/findmnt --json --target /media/backup/stickerbox" not found
Sa 14 Mär 2026 10:30:03 CET <3> CmdFindmnt.cc(CmdFindmnt):43 command '/usr/bin/findmnt --json --target /media/backup/stickerbox' failed: 127
'findmnt' failed
Running list failed for 1 of 1 backup config.
```
### Additional context

`snbk` seems to be overlooked in NixOS, as there is also no configuration module for it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260313.9379a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/68ck4gridib6qhzh0g7x0npy9b0mwbmv-source`

### Notify maintainers

@markuskowa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499786
