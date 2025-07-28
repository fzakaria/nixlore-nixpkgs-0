From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/transmission: Incomplete download directory not automatically created if `transmission.home` changed
Date: Mon, 28 Jul 2025 07:08:52 +0000
Message-ID: <429011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429011
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The "incomplete" downloads folder is created here: https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/nixos/modules/services/torrent/transmission.nix#L429-L434

The `StateDirectory` option on a systemd unit creates the folders relative to /var/lib. So obviously this doesn't work if the home is moved. I'm not sure if *all* these folders need to be created, but Transmission fails to start if the incomplete one doesn't exist, at least. Should change to use systemd-tmpfiles to handle the creation.

### Steps to reproduce

Run Transmission with `config.transmission.home = "/home/transmission"`, it will fail to start.

### Expected behaviour

All directories needed for Transmission to start should be created automatically even if home dir is changed.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.11 (Xantusia), 25.11.20250725.6027c30`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `not found`


### Notify maintainers

@ju1m 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429011
