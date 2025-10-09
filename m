From: "amuttsch" <amuttsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: using withPlugins fails update on new caddy version
Date: Thu, 09 Oct 2025 13:38:52 +0000
Message-ID: <450289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450289
X-GitHub-Login: amuttsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have the following caddy configuration:

```
services.caddy = {
  enable = true;
  package = pkgs.caddy.withPlugins {
    plugins = [ "github.com/greenpau/caddy-security@v1.1.31" ];
    hash = "sha256-gTbGS/IlqWOq/mXD6TuD47ZHxMWZRw19RELZNr4k9hE=";
  };
```

Each time there is an update to caddy, I have to update the `hash`. I think this is due to the build nature, it fetches caddy and the plugins and builds a new binary, for which the hash is checked.

This breaks the system update each time caddy gets an update, because I have to update the hash in my `configuration.nix`.

### Steps to reproduce

Use caddy with a plugin, see above.

### Expected behaviour

the package should not break the system update.

### Screenshots

_No response_

### Relevant log output

```console
$ sudo nixos-rebuild switch --upgrade
...
error: hash mismatch in fixed-output derivation '/nix/store/jz301jq5dxm878851fhgqvhm0dm1gg2l-caddy-src-with-plugins-78d181faaccf98df0a05575b4b17a0e6-2.10.2.drv':
         specified: sha256-uYCCD6nRW5Tm41VIDdbXX/k0CtqKLi99wKIdUf6CpIM=
            got:    sha256-gTbGS/IlqWOq/mXD6TuD47ZHxMWZRw19RELZNr4k9hE=
error: Cannot build '/nix/store/9f479iky0k2cqxaz1wvm7v1sc6nk5v90-caddy-2.10.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g6vcqxnlgxl1w28qwalwx3w1hpxbz611-caddy-2.10.2
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11pre870157.7df7ff7d8e00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"agenix, home-manager, nixos"`
 - nixpkgs: `/nix/store/wbsaxnpxlhlnz7vb49sxyd1s4jcxyphi-nixos/nixos`
```

### Notify maintainers

@Br1ght0ne @stepbrobd @techknowlogick @ryan4yin
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450289
