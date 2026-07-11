From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nftables: Specifying skuid or skgid causes rebuild failures
Date: Sat, 11 Jul 2026 17:41:49 +0000
Message-ID: <540810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540810
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Specifying a custom user or group, via `skuid` or `skgid`, within `networking.nftables.tables.<name>.content` causes system rebuilds to fail.

### Steps to reproduce

1. Add the following code to your system configuration:
```nix
users.users."door" = {
  enable = true;
  isNormalUser = true;
};

networking.nftables = {
  enable = true;
  tables = {
    "offline-user-account" = {
      enable = true;
      name = "filter";
      family = "inet";
      content = ''
        chain input {
          type filter hook output priority 0;
          skuid door counter drop
        }
        chain output {
          type filter hook input priority 0;
          skuid door counter drop
        }
      '';
    };
  };
};
```
2. Run a system rebuild.

### Expected behaviour

nftables should be able to access custom users or groups, allowing the system to rebuild successfully.

### Screenshots

_No response_

### Relevant log output
```console
ruleset.conf:82:9-12: Error: User does not exist
  skuid door counter drop
        ^^^^
```
### Additional context

The attached nftables configuration is meant to disable internet access for a user account called "door".

Replacing instances of `skuid door` with `skuid root` and running `nixos-rebuild` with an `--offline` flag produces working builds, in which the configuration is applied correctly - their `root` accounts aren't able to make network requests (via commands such as `ping`, `curl`, etc.).

It is my theory is that `nixos-rebuild` attempts to apply the nftables configuration before it creates any custom users or groups, causing the error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540810
