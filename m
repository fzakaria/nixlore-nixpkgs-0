From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing.tests.syncthing-folders: Evaluation requires IFD
Date: Mon, 02 Nov 2026 12:14:55 +0000
Message-ID: <582208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582208
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

At the moment, [the version of `pkgs/README.md` that’s in Nixpkgs’s `release-26.05` branch says:](https://github.com/NixOS/nixpkgs/blob/7fb4f4e3e9439086384edf2617881fd56b43ed0f/pkgs/README.md#import-from-derivation)

> [Import From Derivation](https://nixos.org/manual/nix/unstable/language/import-from-derivation) (IFD) is disallowed in Nixpkgs for performance reasons:
> [Hydra](https://github.com/NixOS/hydra) evaluates the entire package set, and sequential builds during evaluation would increase evaluation times to become impractical.

Unfortunately, the version of `syncthing.tests.syncthing-folders` that’s in the `release-26.05` branch does not follow that rule. If you set [Nix’s `allow-import-from-derivation` option](https://nix.dev/manual/nix/2.34/command-ref/conf-file.html?highlight=allow-import#conf-allow-import-from-derivation) to `false` and attempt to evaluate `syncthing.tests.syncthing-folders`, then you will get an error.

### Steps to reproduce

1. Create a new directory that’s named `syncthing-tests-syncthing-folders`

1. Create a new file inside of the `syncthing-tests-syncthing-folders` directory that’s named `flake.nix`. Copy and paste the code from the below “Minimal reproducer” into your `flake.nix` file.

1. Download [this `flake.lock` file](https://gist.github.com/Jayman2000/4d11be7a4b09a08c4f868e65a63f45a0) and place it in the `syncthing-tests-syncthing-folders` directory.

1. Open a terminal.

1. Change directory into the `syncthing-tests-syncthing-folders` directory by running this command:

    ```bash
    cd <path to syncthing-tests-syncthing-folders>
    ```
1. Attempt to build the flake’s default package with Nix’s `allow-import-from-derivation` option set to `false` by running this command:

    ```bash
    nix --extra-experimental-features 'nix-command flakes' --no-allow-import-from-derivation build
    ```
### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/7fb4f4e3e9439086384edf2617881fd56b43ed0f";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.syncthing.tests.syncthing-folders;
    };
}
```
### Expected behaviour

The expected behavior is no IFD and no IFD-related errors

### Screenshots

_No response_

### Relevant log output
```console
$ cd syncthing-tests-syncthing-folders
$ nix --extra-experimental-features 'nix-command flakes' --no-allow-import-from-derivation build
error:
       … while evaluating the attribute 'drvPath'
         at «github:NixOS/nixpkgs/7fb4f4e3e9439086384edf2617881fd56b43ed0f?narHash=sha256-ov%2BEpPYAxDSdu7ykfpU8JadyGld7rZTmUYEXAZk1ZAk%3D»/lib/customisation.nix:427:7:
          426|     // {
          427|       drvPath =
             |       ^
          428|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `driverConfigurationFile':

       … while evaluating the option `driverConfiguration.vms.a.start_script':

       … while evaluating definitions from `/nix/store/dfk1ha8dqyjs19z85b30gx7m51pg8vr9-source/nixos/lib/testing/driver-configuration.nix':

       … while evaluating the option `nodes.a.system.build.toplevel':

       … while evaluating definitions from `/nix/store/dfk1ha8dqyjs19z85b30gx7m51pg8vr9-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `nodes.a.assertions':

       … while evaluating definitions from `/nix/store/dfk1ha8dqyjs19z85b30gx7m51pg8vr9-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `nodes.a.systemd.services':

       … while evaluating definitions from `/nix/store/dfk1ha8dqyjs19z85b30gx7m51pg8vr9-source/nixos/modules/services/networking/syncthing.nix':

       … while evaluating the option `nodes.a.services.syncthing.settings.devices.b.id':

       … while evaluating definitions from `/nix/store/dfk1ha8dqyjs19z85b30gx7m51pg8vr9-source/nixos/tests/syncthing/folders.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot build '/nix/store/7wdp0qysr3apznxybsb3aip6fgzl361d-syncthing-test-certs-b.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
$ printf '%q\n' "$?"
1
$
```
### Additional context

I cannot reproduce this bug using Nixpkgs’s `master` branch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.20261012.7993f34`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `not found`

### Notify maintainers

@zarelit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582208
