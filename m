From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mosquitto: service fails when etc overlay enabled
Date: Thu, 25 Dec 2025 15:29:18 +0000
Message-ID: <474135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474135
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`mosquitto.service` failed to start when I tried to enable etc overlay.

```
systemd[1]: Starting Mosquitto MQTT Broker Daemon...
mosquitto[1945]: 1609460369: mosquitto version 2.0.22 starting
mosquitto[1945]: 1609460369: Config loaded from /nix/store/3nvr9bml6qg02h530ng875w6nxmd0wb5-mosquitto.conf.
mosquitto[1945]: 1609460369: Error: Unable to open acl_file "/etc/mosquitto/acl-0.conf".
mosquitto[1945]: 1609460369: Error opening acl file "/etc/mosquitto/acl-0.conf".
systemd[1]: mosquitto.service: Main process exited, code=exited, status=13/n/a
systemd[1]: mosquitto.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Mosquitto MQTT Broker Daemon.
```

### Steps to reproduce

- Set `system.etc.overlay.enable = true`
- Rebuild the system

### Expected behaviour

mosquitto.service starts successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.0e224ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/z05clkazs9ydlw9ssk55bsszjbcn8qjw-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474135
