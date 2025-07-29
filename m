From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pihole-ftl: configFile access of dnsmasq broken
Date: Tue, 29 Jul 2025 15:28:37 +0000
Message-ID: <429395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429395
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After recent commit by @rhoriguchi to dnsmasq module breaks pihole accessing the config file

### Steps to reproduce

1) nix build with:
```
  services.pihole-ftl = {
    enable = true;
    useDnsmasqConfig = true;
    settings = {
      webserver.port = "9077";
    };
  };
```

### Expected behaviour

build success

### Screenshots

_No response_

### Relevant log output

```console
… while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/wkdwg3b7858jvv53vp7qzbrskg3hrkvc-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/wkdwg3b7858jvv53vp7qzbrskg3hrkvc-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/wkdwg3b7858jvv53vp7qzbrskg3hrkvc-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/wkdwg3b7858jvv53vp7qzbrskg3hrkvc-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."pihole/pihole.toml".source':

       … while evaluating definitions from `/nix/store/87g4h52cky11p0y4w3d8n4b4fb64pg4l-source/nixos/modules/services/networking/pihole-ftl.nix':

       … while evaluating the option `services.dnsmasq.configFile':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.dnsmasq.configFile' was accessed but has no value defined. Try setting the option.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`

### Notify maintainers

@rhoriguchi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429395
