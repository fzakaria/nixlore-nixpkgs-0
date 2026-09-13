From: "SandroHc" <SandroHc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wivrn: 26.6.2 -> 26.9
Date: Sun, 13 Sep 2026 09:40:49 +0000
Message-ID: <562838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562838
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades WiVRn from 26.6.2 to 26.9. Release notes: https://github.com/WiVRn/WiVRn/releases/tag/v26.9.

Also upgrades Monado to commit [f037264d23e2472a444a157370647fcd601ed81b](https://gitlab.freedesktop.org/monado/monado/-/commit/f037264d23e2472a444a157370647fcd601ed81b), as per WiVRn's [monado-rev](https://github.com/WiVRn/WiVRn/blob/v26.9/monado-rev).

PulseAudio support has been removed in https://github.com/WiVRn/WiVRn/commit/52dc6293104f5368bf7fdb48780834190266397c.

Confirmed working on a Quest 3:
```
$ nix run .#wivrn
WiVRn 26.9 starting
For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
Service published: kurisu
Client connected
Server started, PID 68354
 INFO [ipc_server_main_common] WiVRn 'v26.9' starting up...
Setting the OpenVR compatibility library to /nix/store/lqvmq8bvhs78lh4dy363d0q1zdilpga2-xrizer-0.5/lib/xrizer
...
 INFO [client_connected] Client 1 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 1
	application_name: 'wayvr'
...
 INFO [client_connected] Client 2 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 2
	application_name: 'libmonado'
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/562838
base-commit: 3c59a52faebf00c61338aa61535fdeeb50917456
