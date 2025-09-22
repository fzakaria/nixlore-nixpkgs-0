From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: fatal error when using `cscli explain`
Date: Mon, 22 Sep 2025 21:09:27 +0000
Message-ID: <445337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445337
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The crowdsec module generates the `cscli` script, referencing the generated config.yaml file, so that the user does not need to reference it manually.

However, when using the `cscli explain` command, I get the following fatal error: `while loading configuration file: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory`.

It seems that `cscli explain` tries to load the configuration using the default location instead of the generated one.

If I manually create a `/etc/crowdsec/config.yaml` symlink pointing to the generated configuration file, the `cscli explain` command works correctly.
-> However, since the location of the generated config file is not accessible (easily) from outside the module, this must be done manually and will break if the config file changes (and thus changes location)

### Steps to reproduce

- Enable the crowdsec module
- Call `cscli explain` (e.g. `cscli explain --file /var/log/caddy/foo.log --type caddy`)

### Expected behaviour

The `cscli explain` command works correctly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250918.0147c2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`


### Notify maintainers

@M0ustach3 
@TornaxO7 
@06kellyjac 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445337
