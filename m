From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman-tui: Podman cannot find any default service to connect
Date: Mon, 07 Dec 2026 04:21:34 +0000
Message-ID: <598595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598595
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Something is not working correctly after the upgrade to 26.11 with `podman-tui`. Currently, it's unable to connect to any service.

### Steps to reproduce

- Install `podman-tui` using `environment.systemPackages` in `/etc/nixos/configuration.nix`
- Run `podman-tui`

### Minimal reproducer
```nix

```
### Expected behaviour

Application should be able to connect to default service — as before.

### Screenshots

https://github.com/user-attachments/assets/c5576174-c02d-4d2d-bb39-02ea13cc4363

### Relevant log output
```console

```
### Additional context

Podman API Socket unit service is running correctly:
```shell
[user@host:~]$ systemctl status podman.socket 
● podman.socket - Podman API Socket
     Loaded: loaded (/etc/systemd/system/podman.socket; enabled; preset: ignored)
    Drop-In: /nix/store/z7ls7cgiyq2rgvrwbd689mkny32qynrk-system-units/podman.socket.d
             └─overrides.conf
     Active: active (listening) since Sun 2026-12-06 23:00:08 EST; 11min ago
 Invocation: 1605e26090ff4c698fd63a0c0caf68b2
   Triggers: ● podman.service
       Docs: man:podman-system-service(1)
     Listen: /run/podman/podman.sock (Stream)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 0 (limit: 18723)
     Memory: 0B (peak: 256K)
        CPU: 574us
     CGroup: /system.slice/podman.socket

Dec 06 23:00:08 korhal systemd[1]: Starting Podman API Socket...
Dec 06 23:00:08 korhal systemd[1]: Listening on Podman API Socket.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`

### Notify maintainers

@aaronjheng

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598595
