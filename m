From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: eval error for `relay.onionServices` with default `target`
Date: Tue, 14 Oct 2025 17:58:35 +0000
Message-ID: <452013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452013
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/440889 causes an eval error for configs like the following, which were previously accepted:

```nix
services.tor.enable = true;
services.tor.relay.onionServices.bitcoind = {
  version = 3;
  map = [{
    port = 8333;
    # `target` intentionally omitted
  }];
};
```

trace:
```
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/ai2g46ql6kcn88pjv2jyns66i5rvb919-nixpkgs-master-sane/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/ai2g46ql6kcn88pjv2jyns66i5rvb919-nixpkgs-master-sane/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.tor.serviceConfig':

       … while evaluating definitions from `/nix/store/ai2g46ql6kcn88pjv2jyns66i5rvb919-nixpkgs-master-sane/nixos/modules/services/security/tor.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found null: null
```

`--show-trace` reveals this as the source:
```nix
lib.catAttrs "unix" (
  lib.catAttrs "target" (
    lib.concatMap (onionService: onionService.map) (lib.attrValues cfg.relay.onionServices)
  )
);
```

looking at the options makes it a bit more clear:
```nix
target = lib.mkOption {
  default = null;
  type = nullOr (
    submodule (
      { ... }:
      {
        options = {
          unix = optionUnix;
          addr = optionAddress;
          port = optionPort;
        };
      }
    )
  );
};
```

the code added by https://github.com/NixOS/nixpkgs/pull/440889 assumes `target != null`, despite `null` being the default.

### Steps to reproduce

.

### Expected behaviour

.

### Screenshots

.

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

.

### Notify maintainers

@h7x4 @ju1m 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452013
