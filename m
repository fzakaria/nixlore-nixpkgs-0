From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 01:22:44 +0000
Message-ID: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After the merge of #442756, I observed the following phenomena:

I am unable to update NixOS on my VPS via `nixos-switch-ng`. Specifically, after executing the following update command:

 ```bash
 nix run p#nixos-rebuild-ng -- switch --target-host 'hetzner-01' --flake "$HOME/Documents/sync#hetzner-01" --use-substitutes
 ```
 The following error is displayed:

 ```bash
 building the system configuration...
 copying 0 paths...
 updating GRUB 2 menu...
 activating the configuration...
 setting up /etc...
 reloading user units for root...
 Error: Failed to restart nixos-activation.service

 Caused by:
     Message recipient disconnected from message bus without replying
 restarting sysinit-reactivation.target
 reloading the following units: dbus.service
 Done. The new configuration is /nix/store/m3h6bj2hm8q4y7icz9zaa0ffrnnz3mv8-nixos-system-hetzner-01-25.11.20250929.8c51b7f
 ```
After some testing, I found that the key difference is whether I log into target-host using root account.

### Steps to reproduce

Suppose you can ssh into **local** root account via `ssh root@localhost` and another local normal account via `ssh <user>@localhost` while `<user>` have sudo permission.

1. `nixos-rebuild switch --flake <your flake> --target-host root@localhost` will fail with

    ```
    building the system configuration...
    The authenticity of host 'localhost (::1)' can't be established.
    ED25519 key fingerprint is SHA256:URbiP+2I6CqBIkEI2KSbeiF6vEMmJOgL61MRbRkWzJ0.
    This host key is known by the following other names/addresses:
        ~/.ssh/known_hosts:8: [pba.wrvsrx.org]:22223
    Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
    Warning: Permanently added 'localhost' (ED25519) to the list of known hosts.
    copying 0 paths...
    activating the configuration...
    sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint <hidden>
    sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint <hidden>
    setting up /etc...
    sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint <hidden>
    sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint <hidden>
    reloading user units for root...
    Error: Failed to restart nixos-activation.service
    
    Caused by:
        Message recipient disconnected from message bus without replying
    reloading user units for wrvsrx...
    reloading user units for greeter...
    restarting sysinit-reactivation.target
    Done. The new configuration is /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f
    ```
2.  `nixos-rebuild switch --flake <your flake> --target-host <user>@localhost --sudo`

    Everything works fine.

3.  Revert https://github.com/NixOS/nixpkgs/pull/442756 then everything works fine.

### Expected behaviour

The error doesn't appear.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20250929.8c51b7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/2abwa6qs8p3y6hfiv261ks7xzsbgvfdg-source`

### Notify maintainers

@beviu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447360
