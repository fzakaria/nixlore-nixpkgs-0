From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/iocaine: incorrect sandboxing logic
Date: Tue, 29 Sep 2026 20:09:13 +0000
Message-ID: <568370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568370
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The `iocaine` module, as added by #527821, has sandboxing options that are too overzealous and incorrect. Nixocaine module, which PR is based on, allows `AF_INET`, `AF_INET6`, `AF_NETDEV` and `AF_UNIX` unconditionally: https://git.madhouse-project.org/iocaine/nixocaine/src/commit/d2c01a91ef59ebfc6e06f41fae03bd93b591bea6/module/nixos-module.nix#L143-L148

This makes sense, as this is what the upstream vendors for non-NixOS distributions: https://git.madhouse-project.org/iocaine/nixocaine/src/commit/d2c01a91ef59ebfc6e06f41fae03bd93b591bea6/module/nixos-module.nix#L143-L148

The module added makes those conditional: https://github.com/NixOS/nixpkgs/blob/be41c039f3b206f0fdd7cdb8edc23a81b2f1f93b/nixos/modules/services/networking/iocaine.nix#L185-L191

So it locks `AF_INET`, `AF_INET6` and `AF_UNIX` behind `hasUDSbind`, which seemingly checks for the presence of Unix domain sockets: https://github.com/NixOS/nixpkgs/blob/be41c039f3b206f0fdd7cdb8edc23a81b2f1f93b/nixos/modules/services/networking/iocaine.nix#L37-L39

As a result, if an IP address is specified for `server.*.bind` instead of the Unix domain socket, the systemd service does not allow `AF_INET` and `AF_INET6`, so a previously working (on Nixocaine) configuration of binding to `127.0.0.1:12345` ends up crashing, as Iocaine can not do a network bind.

### Steps to reproduce

1. Set up Iocaine like usual, using bind to local address instead of Unix domain sockets:

```
      services.iocaine = {
        enable = true;
        settings.server.main = {
          bind = "127.0.0.1:12345";
          mode = "http";
          use = {
            handler-from = "default";
          };
        };
        settings.handler.default = { };
      };
```

2. Observe Iocaine systemd service fail with `iocaine[2187357]: src/mnl.c:65: Unable to initialize Netlink socket: Address family not supported by protocol` or something similar

### Expected behaviour

Binding to IP addresses should be possible (or warned against with documentation on how to set up Unix domain sockets, idk, but still possible).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The example provided by `services.iocaine.settings` documentation doesn't work, either: https://github.com/NixOS/nixpkgs/blob/72c8803068bf8e85ceeaa03c1b5793b0b3cd1f57/nixos/modules/services/networking/iocaine.nix#L84-L105

It binds to `localhost:2137`, but this configuration actually fails deserialization, because Iocaine [uses `tokio_listener::ListenerAddress` in configuration](https://git.madhouse-project.org/iocaine/iocaine/src/commit/81478c9a762b0272de74d39f8764f8e912e68fc0/iocaine/src/dominatrix/mod.rs#L66), which [doesn't support `localhost` value](https://docs.rs/tokio-listener/0.5.2/tokio_listener/enum.ListenerAddress.html). This is not directly related to sandboxing settings (which would prevent the example from working anyway, of course), and is arguably a bug in tokio-listener crate that Iocaine runs into.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nixchad/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nixchad/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nixchad/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nixchad/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cmjj2ss5jschdlmd9x0dgsdb9frrjgzp-lix-2.95.2/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@imnotpoz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568370
