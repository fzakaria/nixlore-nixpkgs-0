From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kanata: using `configFile`; error: "Could not find the config file..."
Date: Mon, 18 Aug 2025 18:43:53 +0000
Message-ID: <434792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434792
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In `configuration.nix` (with flakes enabled): when I set the path `configFile = <absolute path>/qwerty.kbd` to my config file `qwerty.kbd`, the file is not found.

### Steps to reproduce

1. Create a config file `qwerty.kbd` next to `configuration.nix`
2. `git add qwerty.nix; git commit -m "Config file added"`
3. In `configuration.nix` (with flakes enabled): set the path `configFile = <absolute path>/qwerty.kbd` to the config file `qwerty.kbd`
4. `nixos-rebuild switch`

### Expected behaviour

`nixos rebuild` should run without error

### Screenshots

_No response_

### Relevant log output
```console
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: kanata-internalKeyboard.service
× kanata-internalKeyboard.service
     Loaded: loaded (/etc/systemd/system/kanata-internalKeyboard.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2025-08-18 21:28:44 EEST; 281ms ago
   Duration: 11h 13min 38.312s
 Invocation: 6f912f3e6f3d4f929528ee02949d96f6
    Process: 27083 ExecStart=/nix/store/hfhfy8w4cfbrp80qnq4ndz2cdl7ryia5-kanata-1.8.1/bin/kanata --cfg /home/getreu-dev/projects/config/nixos-desktop/ROOT/etc/nixos/qwerty.kbd --symlink-path ${RUNTIME_DIRECTORY}/internalKeyboard (code=exited, status=1/FAILURE)
   Main PID: 27083 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.5M
        CPU: 68ms

aug   18 21:28:44 rimi1 systemd[1]: Starting kanata-internalKeyboard.service...
aug   18 21:28:44 rimi1 kanata[27083]: 21:28:44.3180 [INFO] kanata v1.8.1 starting
aug   18 21:28:44 rimi1 kanata[27083]: 21:28:44.3180 [ERROR] Could not find the config file (/home/getreu-dev/projects/config/nixos-desktop/ROOT/etc/nixos/qwerty.kbd)
aug   18 21:28:44 rimi1 kanata[27083]: For more info, pass the `-h` or `--help` flags.
aug   18 21:28:44 rimi1 kanata[27083]: Press enter to exit
aug   18 21:28:44 rimi1 kanata[27083]: Error: Could not find the config file (/home/getreu-dev/projects/config/nixos-desktop/ROOT/etc/nixos/qwerty.kbd)
aug   18 21:28:44 rimi1 kanata[27083]: For more info, pass the `-h` or `--help` flags.
aug   18 21:28:44 rimi1 systemd[1]: kanata-internalKeyboard.service: Main process exited, code=exited, status=1/FAILURE
aug   18 21:28:44 rimi1 systemd[1]: kanata-internalKeyboard.service: Failed with result 'exit-code'.
aug   18 21:28:44 rimi1 systemd[1]: Failed to start kanata-internalKeyboard.service.
warning: error(s) occurred while switching to the new configuration
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434792
