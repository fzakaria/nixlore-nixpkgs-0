From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Contracts for file backups
Date: Tue, 19 May 2026 20:35:42 +0000
Message-ID: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Converting back the PR to draft because I got some sizable amount of changes I want to make and you should know that before continuing.**

This PR follows the [RFC 189](https://github.com/NixOS/rfcs/pull/189) to implement a contract for file backups.

File backups means specifically backing up files on a filesystem. Backing up a database using a dump command or taking snapshots of a snapshottable filesystem (e.g. ZFS) are out of scope. Separate contracts will be made for those as seen fit.

# Previous work

This PR supersedes https://github.com/NixOS/nixpkgs/pull/495303 which was introducing a contract for secrets. I am of the opinion that PR, although having similar goals, was doomed to fail from the start because:

1. It touches a subject that has a lot of bagage in nixpkgs - secrets. Although the contract was technically forward compatible with the Vars initiative, I fully understand it still looked like a competitor.
2. The intended providers for the contract - sops-nix, agenix, etc. - live outside of the nixpkgs repo, making it hard to give concrete usage examples.
3. The contract was not fully backwards compatible as it was changing the type of an existing option in the consumers.

This contract does not suffer from the issues.

Two other prior PRs exist that introduced contracts by the wrong end. They started by adding a complex mechanism without a concrete use case and it made it hard to distinguish between intrinsic complexity and accidental complexity. This PR does not suffer from this issue either as it introduces no such mechanism and focuses on the essence of the contract. The PRs are linked at the end of the PR description.

There is also the PR https://github.com/NixOS/nixpkgs/pull/506343 which goes very far, a bit like a research project, and sees what pushing the contracts mechanism can lead to. It answers to the questions like does this work with modular services and others with success. The implementation might change in the future but the answers are there.

Finally, I do use this contract, although with a different naming convention, in my project and it works great for about 10 services https://shb.skarabox.com/contracts-backup.html. The options I chose are the minimal necessary ones to satisfy all those services.

# Contract

This PR creates a standardized option submodule that allows maintainers of a service to codify how their service should be backed up. The submodule provides the following option:
```nix
{
  input = {
    user = mkOption {
      type = types.str;
    };

    sourceDirectories = mkOption {
      type = types.nonEmptyListOf types.str;
    };

    excludePatterns = mkOption {
      type = types.listOf types.str;
      default = [ ];
    };
  };

  output = {
    script = mkOption {
      type = types.package;
    };
  };
}
```
The `input.user` option defines which Unix user the backup service should run under to have the correct permission to backup the wanted files.

The `input.sourceDirectories` option defines which directories to back up.

The `input.excludePatterns` option defines which patterns to exclude from the backup. For example, setting `[ "_exclude" "*.rnd" ]` would exclude the file whose name exactly matches `_exclude` and all files ending in `.rnd`. Note that uniformizing the handling of this option across all providers is important although must still be further expanded in this PR (I'm happy to get suggestions here, TBH I didn’t want to spend too much time making this option perfect before getting more feedback on the PR). The generic test is used to enforce all providers implement this option as expected. See the `Provider` section below for the generic test.

The `output.script` option must be a package whose goal is to provide a uniformized helper on the command line:
```bash
# List snapshots. Must output 1 snapshot by line.
# No format is imposed on what the snapshot should look like
# but copying it verbatim in the restore command must restore that snapshot.
$ <script> snaphots

# Restore a snapshot:
$ <script> restore <snapshot>

# Take a backup:
$ <script> backup

# Pass a custom command to the underlying provider:
$ <script> exec <arg> [<arg> ...]
```
These exact same commands must be understood by all providers. These are enforced by the generic tests, see the `Provider` section below for the generic test.

The user may expose the package provided under the `output.script` option in any way they see fit, including adding them in the `environment.systemPackages` option.

This package, although not strictly necessary from a user perspective, is necessary to make the tests generic as it can then trigger a backup or restore a snapshot ion a standard way for each test. After writing those tests I realized extracting this script was super nice and thus why it appeared as an option here instead of staying internal in the tests.

# Consumer

A service that wants to be backed up, also called a consumer of the file backup contract, must declare and define at least the `input.user` and `input.sourceDirectories` options and optionally the `input.excludePatterns` option. Although the usefulness is limited, the `output.script` option may be referenced by the service. A minimal example is:
```nix
{
  options.services.vaultwarden.fileBackupContract.input = {
    user = mkOption {
      type = types.str;
      default = "vaultwarden";
    };

    sourceDirectories = mkOption {
      type = types.nonEmptyListOf types.str;
      default = [ cfg.dataDir ];
      defaultText = [ "config.services.vaultwarden.dataDir" ];
    };
  };
}
```
The `nextcloud` and `home-assistant` modules are modified to implement this contract. You will notice the implementation is fully backwards compatible and is quite minimal.

# Provider

The `restic`  and `borgbackup` modules are modified to implement this contract. Although the diff here is bigger than for the consumers, the diff is merely a massaging of the options of the contract to match those of the existing `restic` and `borgbackup` providers. Most of the diff is related to the implementation of the script that goes into the `output.script` option. The modifications are fully backwards compatible.

A service that can back up files which wants to become a provider of this contract must:

1. Implement all the options of the contract:
```nix
{
  input = {
    user = mkOption {
      type = types.str;
    };

    sourceDirectories = mkOption {
      type = types.nonEmptyListOf types.str;
    };

    excludePatterns = mkOption {
      type = types.listOf types.str;
      default = [ ];
    };
  };

  output = {
    script = mkOption {
      type = types.package;
      default = pkgs.writeShellApplication { ... };
    };
  };
}
```
Each option must be handled the same way by all providers. This is enforced by making the provider pass the NixOS VM generic test described hereunder.

5. Pass the generic test.

The goal of the generic test is to make sure each provider behaves in the same uniformized way, making them interchangeable.

A provider wanting to implement this contract must add a file at
```
nixos/tests/contracts/fileBackup/<provider name>.nix
```
which imports the generic test function
```
genericTest = import ./genericTest.nix args;
```
and uses it to define a test. A line referencing this new file must be added to `nixos/tests/contracts/default.nix`. The test can then be run with `nix-build -A nixosTests.contracts.fileBackup-<provider name>`.

All generic test functions (for this contract and others) accept one `attrset` as argument which must define the following attributes:

- `providerName (str)`
- `providerRoot (listOf str)` this is the path in the option tree to the provider option implementing the `fileBackupContract`. It is a list because the generic test uses `setAttrByPath` and `getAttrFromPath` to respectively set the `input` and get the `output` of the contract.
- `maintainers` to know who to ping in case of an issue.
- `imports` which is a list of modules which is used both to import the actual provider module to be tested but also to setup any required options needed to initialize the provider, would this be necessary.

Furthermore, the generic test function defines the `test.input` and `test.output` options which follows exactly the same definition as the contract. These can be used in the modules in the `imports` if required by the provider.

# Usage

To make this PR more concrete, a demo file has been added at `nixos/tests/contracts/fileBackup/demo.nix` with a NixOS VM test which shows how the end user would use the `fileBackup` contract.

The demo shows the `restic` and `borgbackup` services using the file backup contract to backup both `nextcloud` and `home-assistant`. This demo file could be moved to the manual instead of living as a NixOS VM test but I wanted to showcase this is actually evaluating and building correctly.
```nix
{
  services.restic.backups."home-assistant" = {
    // Here goes "normal" Restic options
    initialize = true;
    repository = "/opt/restic-repos/${name}";
    passwordFile = "${pkgs.writeText "password" "restic-${name}-password"}";

    pruneOpts = [
      "--keep-daily 7"
      "--keep-weekly 5"
      "--keep-monthly 12"
      "--keep-yearly 75"
    ];

    // Contract option
    fileBackupContract.input = config.services.home-assistant.fileBackupContract.input;
  };
}
```
# Out of Scope

## Options Machinery

All in all, this PR does not do anything magic as far as the module system is concerned and that is its primary goal, keep it simple.

Clearly, the options for the contract are repeated in various places. It is quite evident that it would be beneficial in the long run to somehow define the options once in a source of truth location and be able to reuse them when needed. After all, the diff in the consumers repeat a lot of stuff.

I specifically want to _not_ include this consideration in this PR. The goal here is to focus on the contract itself. What it means to have a file backup contract, what options should go in there, etc. Attempts were made to introduce the machinery to avoid repeating the options in other PRs but these did not receive a lot of attention. If you have ideas though, feel free to comment on those PRs:

- https://github.com/NixOS/nixpkgs/pull/432529 implementation using dependent types
- https://github.com/NixOS/nixpkgs/pull/485453 implementation using functions

## Service Orchestration

Or is it out of scope? Should we stop a service before backing up the files? Should the contract include a "hook" option that triggers a dump of a consumer service's files?

## Streaming Backup

I do have an implementation ready for this but it should probably go into its own follow-up PR.

## Things done

- [x] nix-build -A nixosTests.restic
- [x] nix-build -A nixosTests.borgbackup
- [x] nix-build -A nixosTests.contracts.fileBackup-restic
- [x] nix-build -A nixosTests.contracts.fileBackup-borgbackup
- [x] nix-build -A nixosTests.contracts.fileBackup-demo
- [x] (cd nixos/; nix-build release.nix -A manual.x86_64-linux)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522054
base-commit: beed88e0e42a9ff63b16f0034689b1e10585ea83
