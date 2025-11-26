From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/oink: removed options prevent evaluation
Date: Wed, 26 Nov 2025 23:45:29 +0000
Message-ID: <465428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465428
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

#457573 updated this module to remove the apiKey and secretApiKey, but systemd.services.oink.script is still evaluating these options, causing it to always throw an error.

### Steps to reproduce

- `services.oink.enable  = true`
- rebuild

### Expected behaviour

The systemd script value should not evaulate those options, so that it can build.

### Screenshots

_No response_

### Relevant log output

```console
       … while evaluating the option `systemd.services.oink.serviceConfig':

       … while evaluating definitions from `/nix/store/6wccvb0wrxy3s56mzwn50q8429ckd6zq-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.oink.script':

       … while evaluating definitions from `/nix/store/6wccvb0wrxy3s56mzwn50q8429ckd6zq-source/nixos/modules/services/networking/oink.nix':

       … while evaluating the option `services.oink.settings.apiKey':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.oink.settings.apiKey' can no longer be used since it's been removed. This option has been removed because it would make the API key world-readable.
       Use {option}`apiKeyFile` instead.
       If you insist on keeping the API key world-readable, you can use `oink.apiKeyFile = pkgs.writeText "api-key" "secret";`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251126.3eb5b02`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(quasi): `""`
 - nixpkgs: `/nix/store/p69sfj2i8szr9z115z2pwz0f5f8z3w57-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465428
