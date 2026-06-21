From: "TheToddLuci0" <TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli.extensions.interactive
Date: Sun, 21 Jun 2026 17:26:01 +0000
Message-ID: <533970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533970
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempting to enable the interactive plugin for the azure cli causes build failures caused by incompatible versions of prompt toolkit.

A minimal flake.nix

```nix
{
  description = "A basic flake with a shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.systems.url = "github:nix-systems/default";
  inputs.flake-utils = {
    url = "github:numtide/flake-utils";
    inputs.systems.follows = "systems";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            (azure-cli.withExtensions [
              azure-cli.extensions.interactive
            ])
          ];
        };
      }
    );
}
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327903586

### Relevant log output

```console
error: Cannot build '/nix/store/j4gsnk0fq25lx2lb5aaz8s8rb805bbsh-python3.13-interactive-1.0.0b1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gnq3fac8knb4j663031n48jfh3m0yrf8-python3.13-interactive-1.0.0b1-dist
         /nix/store/zqf7lgpr3mffr2jkhkkbc3q9ij86af6i-python3.13-interactive-1.0.0b1
       Last 25 log lines:
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing wheel setup hook
       > Using wheelUnpackPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > Executing wheelUnpackPhase
       > Finished executing wheelUnpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for interactive-1.0.0b1-py2.py3-none-any.whl
       >   - prompt-toolkit~=1.0.15 not satisfied by version 3.0.52
       >   - prompt-toolkit~=1.0.15 not satisfied by version 3.0.52
       For full logs, run:
         nix log /nix/store/j4gsnk0fq25lx2lb5aaz8s8rb805bbsh-python3.13-interactive-1.0.0b1.drv
error: Cannot build '/nix/store/pk06p9n33vg1r848vcv08x7hip30l4nh-azure-cli-extensions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fgl0avhm71kv0rhi517mpcwddnw7xqml-azure-cli-extensions
error: Build failed due to failed dependency
error: Cannot build '/nix/store/49w60q9kvd73ka9w7qx5insr3kag9k21-python3.13-azure-cli-2.87.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9nj86anjzcg3382jrsbwvn40s3kcpay9-python3.13-azure-cli-2.87.0-dist
         /nix/store/jss4kwksqsm9xkjmsjnyfwikc9apvn8i-python3.13-azure-cli-2.87.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/b9zj1ra4syhc05hj7cqal74xj8b8v7kf-nix-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/67hdzpb5qwqylky9gv0s95h4x7r44j26-nix-shell-env
error: Build failed due to failed dependency
```

### Additional context

https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/by-name/az/azure-cli/extensions-manual.nix#L250-L252

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@techknowlogick 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533970
