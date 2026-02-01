From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sogo: Configuring sogo does not enable TLS by default.
Date: Sun, 01 Feb 2026 13:26:23 +0000
Message-ID: <485933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485933
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When enabling the package TLS is not enabled by default, this, for me, was unexpected behaviour.

### Steps to reproduce

```nix
{ config, pkgs, ... }:{
  security.acme.acceptTerms = true;
  security.acme.email = "acme@example.com";
  networking.firewall.allowedTCPPorts = [ 80 443 ];
  services.postgresql.package = pkgs.postgresql_16;
  services.sogo = {
	enable = true;
	vhostName = "sogo.example.com";
	timezone = "Europe/Berlin";
  };
}
```

Makes sogo accessible through http://sogo.example.com

Adding:
```nix
  services.nginx.virtualHosts."sogo.example.com".enableACME = true;
  services.nginx.virtualHosts."sogo.example.com".forceSSL = true;
```

Fixes the issue

### Expected behaviour

Sogo should be made available through https:// by default.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/485933
