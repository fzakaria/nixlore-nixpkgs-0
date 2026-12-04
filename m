From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] azure-cli-extensions: build manual extensions against the pinned package set
Date: Fri, 04 Dec 2026 18:46:23 +0000
Message-ID: <597605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597605
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extensions-manual.nix was given python3.pkgs instead of azure-cli's own packageset (py.pkgs). Any manual extension that depends on a package azure-cli pins got a second, unpinned copy of it, and the build failed with pythonCatchConflictsPhase:

Logs
```
Dependencies:
msal                              1.38.0
azure-mgmt-resource               24.0.0

Python location '/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14'
Config directory '/build/.azure'
Extensions directory '/nix/store/i4fpbd1mxsi0rafz37xf3f5kk8cplwqp-azure-cli-extensions'

Python (Linux) 3.14.10 (main, Oct 25 2026, 17:12:00) [GCC 16.2.0]

Legal docs and information: aka.ms/AzureCliLegal


Unable to check if your CLI is up-to-date. Check your internet connection.
This command has been deprecated and will be removed in a future release.
Running CLI self-test.

Loading all commands and arguments...
/build/azure-cli-2.93.0-src/src/azure-cli/azure/cli/command_modules/network/aaz/latest/network/network_watcher/packet_capture/_create.py:21: SyntaxWarning: "\C" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\C"? A raw string is also an option.
  az network network-watcher packet-capture create --network-watcher-name "NetworkWatcher_eastus2euap" --packet-capture-name "clitestpcap" --resource-group "NetworkWatcherRG" --storage-location '{"storageId": "/subscriptions//resourceGroups//providers/Microsoft.Storage/storageAccounts/", "filePath": "C:\Captures\testByCli.cap"}' --target "/subscriptions/*****/resourceGroups//providers/Microsoft.Compute/virtualMachines/testVmName"
Commands loaded OK.

Retrieving all help...
Help loaded OK.

CLI self-test completed: OK
installCheckPhase completed in 35 seconds
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'azure_mgmt_compute':
  azure_mgmt_compute 34.1.0 (/nix/store/z06bdv8q2m1w3wzwxmy1343hi19z0z1p-python3.14-azure-mgmt-compute-34.1.0)
    dependency chain:
      this derivation: /nix/store/2q6vi2iqqc7k7sshjbski99q11jnb3yk-python3.14-azure-cli-2.93.0
      ...depending on: /nix/store/z06bdv8q2m1w3wzwxmy1343hi19z0z1p-python3.14-azure-mgmt-compute-34.1.0
  azure_mgmt_compute 39.0.0 (/nix/store/6zdpay3havjf7pznz9dndp5jfnjl7wv9-python3.14-azure-mgmt-compute-39.0.0)
    dependency chain:
      this derivation: /nix/store/2q6vi2iqqc7k7sshjbski99q11jnb3yk-python3.14-azure-cli-2.93.0
      ...depending on: /nix/store/6zdpay3havjf7pznz9dndp5jfnjl7wv9-python3.14-azure-mgmt-compute-39.0.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
Disclosure: Triaged with assistance from AI

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597605
base-commit: 44e064c2e9b25ccc28cfcc7d059e12d6447719a2
