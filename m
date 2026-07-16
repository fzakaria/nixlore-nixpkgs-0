From: "seneschall" <seneschall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop
Date: Thu, 16 Jul 2026 09:15:12 +0000
Message-ID: <542512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542512
X-GitHub-Login: seneschall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Running `sudo nixos-rebuild boot` or `nixos-rebuild dry-build` on a system with the following `flake.nix`:

```nix
{
  description = "System Config Simon's Nix PC";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    {
      # `nixos` is the hostname here
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
        ];
      };

    };
}
```

where `vesktop` is being installed in the `configuration.nix` via

```nix
  environment.systemPackages = with pkgs; [
    ...
    vesktop
];
```

results in the derivation failing to build because the `vesktop` package depends on `electron-40.10.5` which has been marked as insecure. See the excerpt from the full stack trace below (obtained with `nixos-rebuild dry-build --show-trace`).

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
… while evaluating derivation 'vesktop-1.6.5'
         whose name attribute is located at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'postFixup' of derivation 'vesktop-1.6.5'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/by-name/ve/vesktop/package.nix:143:3:
          142|
          143|   postFixup =
             |   ^
          144|     lib.optionalString stdenv.hostPlatform.isLinux ''

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/by-name/ve/vesktop/package.nix:144:5:
          143|   postFixup =
          144|     lib.optionalString stdenv.hostPlatform.isLinux ''
             |     ^
          145|       makeWrapper ${electron}/bin/electron $out/bin/vesktop \

       … while calling 'optionalString'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/strings.nix:776:26:
          775|   */
          776|   optionalString = cond: string: if cond then string else "";
             |                          ^
          777|

       … in the condition of the assert statement
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/lib/customisation.nix:419:13:
          418|           outPath =
          419|             assert condition;
             |             ^
          420|             drv.outPath;

       … while evaluating the attribute 'handled'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/check-meta.nix:727:9:
          726|         valid = "no";
          727|         handled = handle {
             |         ^
          728|           inherit attrs meta;

       … from call site
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/check-meta.nix:727:19:
          726|         valid = "no";
          727|         handled = handle {
             |                   ^
          728|           inherit attrs meta;

       … while calling 'handle'
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/check-meta.nix:664:5:
          663|   handle =
          664|     {
             |     ^
          665|       attrs,

       … while calling the 'seq' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/check-meta.nix:698:5:
          697|     # Give all warnings first, then error if any
          698|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          699|

       … while calling the 'throw' builtin
         at «github:nixos/nixpkgs/753cc8a3a87467296ddd1fa93f0cc3e81120ee46?narHash=sha256-KesHgItiZPgGX740axSiQLcIQ8D24MDqNpkKYWIek8k%3D»/pkgs/stdenv/generic/check-meta.nix:686:13:
          685|           else
          686|             throw msg;
             |             ^
          687|

       error: Refusing to evaluate package 'electron-40.10.5' in /nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source/pkgs/development/tools/electron/binary/generic.nix:50 because it is marked as insecure

       Known issues:
        - Electron version 40.10.5 is EOL
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

Vesktop package refuses to build for unstable because the package depends on Electron version 40.10.5 which has been marked as insecure. Thank you for looking into this!
 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542512
