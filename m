From: "nemonical" <nemonical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyphanet: build failure
Date: Sun, 04 Oct 2026 10:16:19 +0000
Message-ID: <570114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570114
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

when trying to build a nixos configuration with `services.hyphanet.enable = true;` i get this error:

```
building the system configuration...
error:
       … while calling the 'head' builtin
         at «github:nixos/nixpkgs/e94cb152ed51bd6e24eb4a41f1460252beb52cd2?narHash=sha256-VVTPf%2BHyd5ebpjBMHmrLMSBIeW6ls48Bqtosj7CNKLA%3D»/lib/attrsets.nix:1729:13:
         1728|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1729|             head values
             |             ^
         1730|           else

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/e94cb152ed51bd6e24eb4a41f1460252beb52cd2?narHash=sha256-VVTPf%2BHyd5ebpjBMHmrLMSBIeW6ls48Bqtosj7CNKLA%3D»/lib/modules.nix:1181:7:
         1180|     // {
         1181|       value = addErrorContext "while evaluating the option `${showOption loc}':" (
             |       ^
         1182|         # Apply the 'apply' function to the merged value. This allows options to

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/2s013d7g7sna6rls7nk0yy8343h6mdiw-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - Exactly one of users.users.freenet.isSystemUser and users.users.freenet.isNormalUser must be set.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."over-the-rainbow".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

```

### Steps to reproduce

-  add `services.hyphanet.enable = true` to nixos config
- run `sudo nixos-rebuild switch`

### Expected behaviour

it should build the hyphanet module the way it used to before it was renamed to `freenet`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260925.e94cb15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/2s013d7g7sna6rls7nk0yy8343h6mdiw-source`

### Notify maintainers

@nagy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570114
