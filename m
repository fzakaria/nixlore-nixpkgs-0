From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fail2ban sandbox
Date: Tue, 24 Nov 2026 00:05:22 +0000
Message-ID: <592334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592334
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **nixos/tests/fail2ban: test the iptables ban action**
- **nixos/fail2ban: tighten systemd sandbox**

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ systemd-analyze security --offline=true $(nix-build fail2ban-sandbox.nix -A iptables --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link)/fail2ban.service | tail -1
→ Overall exposure level for fail2ban.service: 5.8 MEDIUM 😐

$ systemd-analyze security --offline=true $(nix-build fail2ban-sandbox.nix -A iptables --no-out-link)/fail2ban.service | tail -1
→ Overall exposure level for fail2ban.service: 2.4 OK 🙂
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 592334 --no-shell --print-result
```
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.fail2ban --no-out-link
/nix/store/j2jb44qk4dz0g42w1s53d1q8fm8zxqzc-vm-test-run-fail2ban

$ nix-build fail2ban-exporter-vm.nix --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link
/nix/store/33bfpdic75wgi8q0x5dn8wqnrj6aw877-vm-test-run-fail2ban-exporter-vm

$ nix-build fail2ban-exporter-vm.nix --no-out-link
/nix/store/7hb9z4nc6b0kdq75ndsj0d30vyq6d2g5-vm-test-run-fail2ban-exporter-vm
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592334
base-commit: b25594d191fbfc0c42b2f128817a07c9ad9d1347
