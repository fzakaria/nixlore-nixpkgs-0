From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/clash-verge: fix process name resolution in service mode
Date: Thu, 25 Jun 2026 08:50:09 +0000
Message-ID: <535194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535194
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

When clash-verge runs as a systemd service with the existing hardening configuration, it cannot resolve connection process names. This breaks `PROCESS-NAME` and similar process-based rules because the service lacks the necessary Linux capabilities to read `/proc/<pid>` entries of other processes.
This is the same issue reported for mihomo https://github.com/MetaCubeX/mihomo/issues/961, which was fixed in nixpkgs via an opt-in processesInfo option  #436367.

Meanwhile, because the systemd unit runs as the root user and has the `CAP_SYS_PTRACE` capability, the `ProtectProc` parameter becomes ineffective, so I removed it directly from the `serviceConfig`.
See also: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=

The above summary has been polished and translated by LLM.

cc @HHR2020 for reviewing.

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic fsunctionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535194
base-commit: f01f96aeb7c76b0203aba4cce93326739062b85d
