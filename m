From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wivrn: server failed to start
Date: Mon, 05 Jan 2026 20:00:35 +0000
Message-ID: <477256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477256
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The dashboard give the error:

> Server failed to start

and i can't click anything. So it is not usable.

The server is actually running in the background.

### Steps to reproduce

1. Setup wivrn
```
  services.wivrn = {
    enable = true;
    openFirewall = true;

    # Write information to /etc/xdg/openxr/1/active_runtime.json, VR applications
    # will automatically read this and work with WiVRn (Note: This does not currently
    # apply for games run in Valve's Proton)
      defaultRuntime = true;

    # Run WiVRn as a systemd service on startup
    autoStart = true;
  };
```
following https://wiki.nixos.org/wiki/VR#WiVRn

2. Make sure the computer is restarted after system rebuild
3. Run `wivrn-dashboard` (and see the error)

### Expected behaviour

no errors, working wireless VR setup

### Screenshots

https://github.com/user-attachments/assets/a18c33f5-dc02-4274-a841-9baed9602134

### Relevant log output

server_logs.txt
```console
[2026-01-05T11:56:17.928] WiVRn 25.12 starting
[2026-01-05T11:56:17.928] For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
[2026-01-05T11:56:17.928] Removing stale socket file "/run/user/1000/wivrn/comp_ipc"
[2026-01-05T11:56:17.965] Address already in use
```
the server is running:
```console
[davidak@gaming:~]$ ps aux | grep wivr
davidak     2039  0.0  0.0 375492 32016 ?        Ssl  10:56   0:00 /nix/store/cwg23i5x9kwsiqr0qxsc40fy665rw6ab-wivrn-25.12/bin/wivrn-server --systemd
```
### Additional context

Hardware:

CPU: Intel i9-9900K
GPU: Nvidia RTX 4070
Memory: G.Skill Ripjaws 64 GB DDR4 RAM (3200 MHz)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3064.64049ca74d63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/lxfwbq8lv7jwsfbqmr28fmj6v4b8hqnb-nixos-25.11/nixos`

### Notify maintainers

@ImSapphire @PassiveLemon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477256
