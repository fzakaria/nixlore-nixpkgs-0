From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tuned: erroneously rejecting unknown keys
Date: Mon, 18 May 2026 01:51:06 +0000
Message-ID: <521416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521416
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Due to the use of `lib.mkOption` for submodules inside an INI freeform type submodule, nix will reject unknown keys inside the submodule even though they are legal INI. This is problematic due to missing keys like `services.tuned.ppdSettings.main.sysfs_acpi_monitor`, which are supported upstream. 

### Steps to reproduce

```nix
services.tlp.enable = false;
services.tuned.enable = true;
services.tuned.ppdSupport = true;
services.tuned.ppdSettings.main.sysfs_acpi_monitor = true;
```

### Expected behaviour

Certainly any supported-by-upstream key (like `sysfs_acpi_monitor`) should work. For the sake of forwards-compatibility (and hence maintainability), all other valid INI should also work.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-hipparchus-26.05.20260505.549bd84'
         whose name attribute is located at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-hipparchus-26.05.20260505.549bd84'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/nixos/modules/system/activation/top-level.nix:64:7:
           63|       passAsFile = [ "extraDependencies" ];
           64|       buildCommand = systemBuilder;
             |       ^
           65|

       … while evaluating the option `environment.etc."tuned/ppd.conf".source':

       … while evaluating definitions from `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source/nixos/modules/services/hardware/tuned.nix':

       … while evaluating the option `services.tuned.ppdSettings.main':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.tuned.ppdSettings.main.sysfs_acpi_monitor' does not exist. Definition values:
       - In `/nix/store/qx0jb64i9fj71y6a1dv5z0wwx08gn7l7-source/host/tuned': true

       Did you mean `services.tuned.ppdSettings.main.default' or `services.tuned.ppdSettings.main.battery_detection'?
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."hipparchus".config.system.build.toplevel'' returned non-zero exit status 1.
```

### Additional context

Interestingly, I can only get the error to trigger at build-time and not at check-time (`nix flake check`). I thought all type-checking also occurred at check-time.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`



### Notify maintainers

@getchoo (not the maintainer, but they appear to have introduced the relevant code)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521416
