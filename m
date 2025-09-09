From: "EliRibble" <EliRibble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vikunja: Error on overriding default bind interface
Date: Tue, 09 Sep 2025 13:32:31 +0000
Message-ID: <441466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441466
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

By default the vikunja module binds `:3456`. If a user wants to bind something else, like say `127.0.0.1:3456` they'll get an error unless they use `lib.mkForce`.

### Steps to reproduce

```
services.vikunja.settings.service.interface = "127.0.0.1:3456";
```

### Expected behaviour

The override should work without error

### Screenshots

_No response_

### Relevant log output

```console
error: The option `services.vikunja.settings.service.interface' has conflicting definition values:
       - In `/nix/store/rrxzdmray43va6lqfim6r59grhwipqv8-source/modules/system/vikunja.nix': "127.0.0.1:3456"
       - In `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source/nixos/modules/services/web-apps/vikunja.nix': ":3456"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

### Additional context

I think [the code](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-apps/vikunja.nix#L108) just needs to be:
```
interface = lib.mkDefault ":${toString cfg.port}";
```

### System metadata

```
> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`
```

### Notify maintainers


@leona-ya 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/441466
