From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nscd: harden nsncd service
Date: Mon, 23 Nov 2026 23:20:47 +0000
Message-ID: <592321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592321
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the sandbox that nsncd upstream ships in its own nsncd.service. NixOS writes its own unit and left these settings out. The score in `systemd-analyze security` drops from 8.2 EXPOSED to 3.1 OK.

Only nsncd gets them. glibc nscd starts as root and drops privileges itself, so it needs CAP_SETUID and CAP_SETGID.

Ref NixOS/nixpkgs#377827

Assisted-By: Claude Code Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ systemd-analyze security --offline=true $(nix-build nscd-harden-nsncd.nix -A nsncd --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link)/nscd.service | tail -1
unpacking 'https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz' into the Git cache...
→ Overall exposure level for nscd.service: 8.2 EXPOSED 🙁

$ systemd-analyze security --offline=true $(nix-build nscd-harden-nsncd.nix -A nsncd --no-out-link)/nscd.service | tail -1
→ Overall exposure level for nscd.service: 3.1 OK 🙂
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 592321 --no-shell --print-result
```
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ for t in nscd avahi sssd-ldap kanidm systemd-timesyncd-nscd-dnssec systemd-machinectl; do nix-build -A nixosTests.$t --no-out-link; done
/nix/store/8shlav1n0kb938syc4qh6ypqbwp2klpf-vm-test-run-nscd
/nix/store/cjn2haviwl6mf0384nkz47j04lmzdvlr-vm-test-run-avahi
/nix/store/304kshpahsfgb4dkwyvb9ilr5ah5135x-vm-test-run-sssd-ldap
/nix/store/ffcj2hshfh3mng23cryiy955fxlmb6wa-vm-test-run-kanidm-1.12.1
/nix/store/3q6w973h5fwk2mcghax05cq1h1mjwd5j-vm-test-run-systemd-timesyncd-nscd-dnssec
/nix/store/1pnb7mkspjfg3qj5h0zgj8gkn2q6x0b6-vm-test-run-systemd-machinectl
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592321
base-commit: bd18cea4952f914c406066a07f62a0948a0ccb6c
