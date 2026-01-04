From: "trettstadt" <trettstadt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ytdl-sub: ProtectSystem is set to strict and output paths cannot be defined as writable
Date: Sun, 04 Jan 2026 17:58:18 +0000
Message-ID: <476915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476915
X-GitHub-Login: trettstadt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In my NixOs config I specified an output directory that is located on the mount of my data disk, but kept getting the error that the filesystem is read-only. This is because in the settings for the systemd unit ProtectSystem is set to `strict` which makes all filesystems read-only. As a workaround I can set this option to `full` instead or specify paths that should be writable. The module should either set the option to `full` or provide an option to specify writable directories.

### Steps to reproduce

1. Create a configuration for `ytdl-sub`:
```
{
  config,
  lib,
  pkgs,
  ...
}: {
  # Enable and configure ytdl-sub
  services.ytdl-sub = {
    instances.default = {
      enable = true;
      config = {
      };
      subscriptions = {
        "__preset__" = {
          "overrides" = {
            "music_video_directory" = "path to music videos";
          };
        };
        "My Music Videos" = {
          ...
        };
      };
      schedule = "0/6:0";
    };
  };
}
```
2. Do a `nixos-rebuild switch`.
3. Start the service with `systemctl start ytdl-sub-default.service`.
4. Show the logs with `journalctl -f -u ytdl-sub-default.service`.

### Expected behaviour

The service should not throw errors regarding a read-only filesystem. Instead paths should be writable by default or writable paths should be configurable with a new option.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3064.64049ca74d63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"agenix, nixos-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/lxfwbq8lv7jwsfbqmr28fmj6v4b8hqnb-nixos-25.11/nixos`

### Notify maintainers

@Defelo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476915
