From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unifi
Date: Fri, 18 Sep 2026 05:53:43 +0000
Message-ID: <564447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564447
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I try to build unifi from unstable and my build machine (a Proxmox LXC container with 5 CPU cores and 8GB of RAM) build for 3H after gitea interrups it. It is always at mongodb. Since this package has no maintainers and is needed for unifi I ping you instead. Sorry when this isn't ok, than close this issue pls.
This is my config:
```nix
services.unifi.enable = true;
environment.systemPackages = [ pkgs.unifi ];
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
querying info about '/nix/store/3ywv6whcr74l6p95pdbyp43rbj7zfzi0-activate' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/3ywv6whcr74l6p95pdbyp43rbj7zfzi0.narinfo'...
querying info about '/nix/store/30bhmvpj8b07zj6nwb8pcgdjyfyz46y0-mongodb-7.0.40' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/30bhmvpj8b07zj6nwb8pcgdjyfyz46y0.narinfo'...
these 7 derivations will be built:
  /nix/store/h92wiij6j0v4yga0ys2jgphv0dmrl242-mongodb-7.0.40.drv
  /nix/store/40shjnqc6dbcad568rw5q874n58mss4p-X-Restart-Triggers-unifi.drv
  /nix/store/p8vfqdlz72pfg5n0lcjnj0hmzd4p04k0-unit-unifi.service.drv
  /nix/store/hzibp4qvb4glcaw649p92iivbcqf459b-system-units.drv
  /nix/store/jmxganl1q4jklq1wzhp3q9vmixqxwykk-etc.drv
  /nix/store/k29hkx83mjdb7lzhi8rcvfacdn32nbv3-activate.drv
  /nix/store/3v45gllhybbdnggwcls57h5jrirzcl58-nixos-system-unnamed-lxc-proxmox-26.11.20260902.3ed67ec.drv
building '/nix/store/h92wiij6j0v4yga0ys2jgphv0dmrl242-mongodb-7.0.40.drv'...
```

### Additional context

I don't post the log lines with `evaluating file` since there are a lot, only the log after that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14-12-pve, NixOS, 26.11 (Zokor), 26.11.20260902.3ed67ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c4ymw711a6r51sgvazgk9kvy1r6cxqhy-source`

### Notify maintainers

@globin @Patryk27

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564447
