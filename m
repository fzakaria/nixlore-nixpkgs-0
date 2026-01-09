From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/yggdrasil: module system details end up serialized in yggdrasil config
Date: Fri, 09 Jan 2026 18:16:07 +0000
Message-ID: <478482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478482
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the changes in https://github.com/NixOS/nixpkgs/pull/444604, yggdrasil settings under `services.yggdrasil.settings` no longer respect module system priorities/ordering, instead the module system details get serialized into the yggdrasil config, resulting in an invalid yggdrasil configuration that causes the program to fail to start.

### Steps to reproduce

```nix
let
  nixpkgs = builtins.getFlake "github:nixos/nixpkgs/5f0e96d0c333e1313107064f657c594eecabe5c3";
in
(nixpkgs.lib.nixosSystem {
  modules = [
    { nixpkgs.hostPlatform = builtins.currentSystem; }
    (
      { lib, ... }:
      {
        services.yggdrasil = {
          enable = true;
          settings.IfName = lib.mkDefault "ygg0";
        };
      }
    )
  ];
}).config.systemd.units."yggdrasil.service".unit
```

Build the yggdrasil systemd unit from the file above (notice the usage of `lib.mkDefault`), then inspect the yggdrasil configuration

```
{"AllowedPublicKeys":[],"IfName":{"_type":"override","content":"ygg0","priority":1000},"Listen":[],"Peers":[]}
```

Yggdrasil fails to unmarshal the configuration and fails to start as a result.

### Expected behaviour

Module system details are fully resolved prior to serializing to yggdrasil config.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.5`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`

### Notify maintainers

@gazally @nagy @pinpox 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478482
