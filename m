From: "mfortner" <mfortner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.authelia: assertion triggers when authelia instance is disabled
Date: Tue, 07 Jul 2026 23:32:25 +0000
Message-ID: <539408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539408
X-GitHub-Login: mfortner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/nixos/modules/services/security/authelia.nix#L457

Merely referring to an authelia instance that doesn't have secrets setup yet will cause this assertion to trigger during nixos-rebuild, even when services.authelia.instances.<name>.enable is false

### Steps to reproduce

any interaction with a specific instance is enough, eg adding the following to my nixosConfiguration:

services.authelia.instances.assert-test.enable = false;

then

nixos-rebuild build

### Expected behaviour

since the assert checks requirements of the authelia service, it should only fire when the service is enabled.  In my experience, other nixos modules act that way.

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'head' builtin
         at «github:nixos/nixpkgs/d407951447dcd00442e97087bf374aad70c04cea?narHash=sha256-8i/87eeoqiGE4yOTjwSA3Eh/ziJRQEmd/unYU%2BK27sk%3D»/lib/attrsets.nix:1719:13:
         1718|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1719|             head values
             |             ^
         1720|           else

       … while evaluating the attribute 'value'
         at «github:nixos/nixpkgs/d407951447dcd00442e97087bf374aad70c04cea?narHash=sha256-8i/87eeoqiGE4yOTjwSA3Eh/ziJRQEmd/unYU%2BK27sk%3D»/lib/modules.nix:1149:7:
         1148|     // {
         1149|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1150|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - Authelia requires a JWT Secret and a Storage Encryption Key to work.
       Either set them like so:
       services.authelia.assert-test.secrets.jwtSecretFile = /my/path/to/jwtsecret;
       services.authelia.assert-test.secrets.storageEncryptionKeyFile = /my/path/to/encryptionkey;
       Or set services.authelia.assert-test.secrets.manual = true and provide them yourself via
       environmentVariables or settingsFiles.
       Do not include raw secrets in nix settings.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

    @06kellyjac
    @nicomem
    @connor-grady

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539408
