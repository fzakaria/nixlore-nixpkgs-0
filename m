From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/initrd-ssh.nix: host key name mangling incompatible with boot.initrd.secrets and systemd
Date: Thu, 04 Jun 2026 15:45:25 +0000
Message-ID: <528008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528008
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Enabling `ssh` in initrd requires a ssh host key which is placed into the `initrd` secrets.  When using systemd-boot (the default in 26.05), only Nix paths or strings that represent paths into the Nix store are allowed as initrd secrets.

If you pass a Nix path to `boot.initrd.network.ssh.hostKeys` it will get turned into a string starting with "/etc/ssh" which is rejected by the secrets assertion in `stage-1.nix`.

Furthermore, the error message from `stage-1.nix` says:

```
boot.initrd.secrets values must be unquoted paths when
using a bootloader that doesn't natively support initrd
secrets, e.g.:

  boot.initrd.secrets = {
    "/etc/secret" = /path/to/secret;
  };

Note that this will result in all secrets being stored
world-readable in the Nix store!
```

Which is misleading because the assertion clearly allows strings if they are paths in the Nix store:

```nix
builtins.isString source && hasPrefix builtins.storeDir source
```


### Steps to reproduce

Enable ssh in initrd with a path:

```nix
boot.initrd.network = {
  enable = true;

  ssh = {
    enable = true;
    authorizedKeys = ["some key here"];
    hostKeys = [ ../path/to/key ];
  };
};
```



### Expected behaviour

Using a path in `hostKeys` should work.

`initrd-ssh.nix` should not mangle paths.  (Note: The `initrdKeyPath` function is not needed because store paths do work for secrets.)


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/bwm48a4yxj9vz89zn4d0838ssxkyafw6-i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`


### Notify maintainers

@vcunat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528008
