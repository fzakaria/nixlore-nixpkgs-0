From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/nixos-containers: fix interface name escaping in systemd.device unit name
Date: Fri, 09 Jan 2026 09:19:53 +0000
Message-ID: <478341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478341
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd escapes interface names in generated .device units. e.g. `dummy-test -> dummy\x2dtest`

When a non-alphanumeric interface (e.g. dummy-test) is set in `containers.<name>.interfaces` and autoStart is enabled, systemd will wait for a wrong device, resulting a 5 minutes delay to start the container. Logs:
```
subtest: Simple dummy interface is up, with autoStart enabled
autoStart: waiting for unit container@autoStart
autoStart: waiting for the VM to finish booting
autoStart: Guest shell says: b'Spawning backdoor root shell...\n'
autoStart: connected to guest root shell
autoStart: (connecting took 0.00 seconds)
autoStart: (finished: waiting for the VM to finish booting, in 0.00 seconds)
autoStart # [  312.936817] systemd[1]: sys-subsystem-net-devices-dummy-test.device: Job sys-subsystem-net-devices-dummy-test.device/start timed out.
autoStart # [  312.952269] systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/dummy/test.
autoStart # [  312.958761] systemd[1]: sys-subsystem-net-devices-dummy-test.device: Job sys-subsystem-net-devices-dummy-test.device/start failed with result 'timeout'.
autoStart # [  312.975636] systemd[1]: Starting Container 'autoStart'...
```
This pr will fix this.

## Things done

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478341
base-commit: 42861ec0c77f412bec10a17fb5323729d3f06c7d
