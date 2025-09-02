From: "jarkad" <jarkad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/atop: atopgpud ERROR: Shared lib 'libnvidia-ml' probably not installed!
Date: Tue, 02 Sep 2025 17:47:11 +0000
Message-ID: <439661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439661
X-GitHub-Login: jarkad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When I set `programs.atop.atopgpu.enable = true;`, `atopgpu.service` fails to start, because it cannot find `libnvidia-ml.so`.

### Steps to reproduce

1. add to `configuration.nix` the following:
   ```
     programs.atop = {
       enable = true;
       atopgpu.enable = true;
     };
   ```
2. `nixos-rebuild test`
3. `systemctl status atopgpu`

### Expected behaviour

The atopgpu dæmon should run.

### Screenshots

_No response_

### Relevant log output

```console
$ systemctl status atopgpu.service 
● atopgpu.service - Atop GPU stats daemon
     Loaded: loaded (/etc/systemd/system/atopgpu.service; enabled; preset: ignored)
    Drop-In: /nix/store/qh64wspyd1c8q2dwc9s4xd0wg2sj11bs-system-units/atopgpu.service.d
             └─overrides.conf
     Active: active (exited) since Tue 2025-09-02 19:04:46 CEST; 32min ago
 Invocation: 6b837ddebdab441c88d36cc4b6ebd288
       Docs: man:atopgpud(8)
    Process: 2198 ExecStart=/nix/store/j864y3p0sb1b88xpiycq8zvccg3052sg-atop-2.12.0/bin/atopgpud (code=exited, status=0/SUCCESS)
   Main PID: 2198 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 25.4M read, 0B written
   Mem peak: 23M
        CPU: 116ms

Sep 02 19:04:46 lap systemd[1]: Starting Atop GPU stats daemon...
Sep 02 19:04:46 lap .atopgpud-wrapp[2198]: atopgpud ERROR: Shared lib 'libnvidia-ml' probably not installed!
Sep 02 19:04:46 lap systemd[1]: Finished Atop GPU stats daemon.
```

### Additional context

This appears to be a repeat of #209416. Strangely, it was already fixed by #209505, but I cannot find its commits in history of `pkgs/development/python-modules/pynvml/default.nix`. It appears that `master` branch was hard-reset at some point, losing that PR in process. I suspect that re-applying that PR should fix the error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250810.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/u/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/u/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/u/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/u/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/u/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jangvcv2iqb6h7dglkp4z4bshnnb47pb-lix-2.91.3/share`
 - nixpkgs: `/nix/store/slg3w6v0p9xvqwp2jmzipmgg99a2ybb5-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/439661
