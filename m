From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/console: useXkbConfig writes store path, shown at boot password prompt
Date: Sun, 07 Jun 2026 16:22:22 +0000
Message-ID: <529189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529189
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`console.useXkbConfig = true` writes a store path into `/etc/vconsole.conf`:

    KEYMAP=/nix/store/i7vm1bglldz8w588a98va8p99v47kjyc-xkb-console-keymap

systemd 260 shows the active keymap on the LUKS/cryptsetup password prompt, so
Plymouth displays this raw store path instead of a readable layout name.

`KEYMAP=` is meant to be a short keymap name (defaults to `us`), not a path — see
[vconsole.conf(5)](https://www.freedesktop.org/software/systemd/man/latest/vconsole.conf.html).

### Steps to reproduce

```nix
services.xserver.xkb.layout = "us,ru";
console.useXkbConfig = true;
boot.initrd.systemd.enable = true;
boot.plymouth.enable = true;
```

Boot an encrypted host -> the password prompt shows `/nix/store/...`. (`/nix/store/i7vm1bglldz8w588a98va8p99v47kjyc` at current unstable revision)

### Expected behaviour

A readable layout name at the prompt, not a `/nix/store` path.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Related: #411374 (`useXkbConfig` is broken).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/qbddvhp9mjj2d9r2zn8bdqd9bpk2ml92-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529189
