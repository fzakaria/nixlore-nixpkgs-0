From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/Syncthing: ignorePatterns breaks if folder id has space in it
Date: Tue, 03 Mar 2026 01:34:54 +0000
Message-ID: <496052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496052
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The use of `services.syncthing.settings.folders.<name>.ignorePatterns` on folders with a space in the name breaks init command. ignorePatterns don't work, and any folders that would appear after that folder in the command are not put into the config at all. Seems like the quotes in the command end after the first word.

### Steps to reproduce

Something like:
```
...
  services.syncthing.folders."A Folder" = {
    path = "/A Folder/with or without spaces";
    ignorePatterns = [  "*patterns with or without spaces" ];
  };
...
```
Run `$ sudo nixos-rebuild switch` (which hangs on starting systemctl-init.service) then `$ systemctl status syncthing-init` and the current command will be something like:
```
├─747121 /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash /nix/store/ip1dqwff34m026qnnxhhz7cl5gc10xnb-merge-syncthing-config
└─747411 /nix/store/jqfr3p49g3lch84y45jfzw9fshlv8jyp-curl-8.17.0-bin/bin/curl -sSLk -H @/run/syncthing-init/headers --retry 1000 --retry-delay 1 --retry-all-errors -d "{\"ignore\": [\"*patterns with or without spaces\"]}" -X POST "127.0.0.1:8384/rest/db/ignores?folder=A" Folder
```
Note the incorrect quotes at the end.

Because it hangs on that command, nothing after it is included in the configuration.

### Expected behaviour

Adding an ignorePattern doesn't break anything that would otherwise work.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.73, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@zorrobert @Jayman2000 @universenox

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496052
