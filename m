From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/stirling-pdf: let LibreOffice run under the service hardening
Date: Tue, 27 Oct 2026 04:07:02 +0000
Message-ID: <579508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579508
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #579507

Office-to-PDF conversion (`/api/v1/convert/file/pdf`: xlsx, docx, csv, …) always fails with HTTP 500, because two of the module's hardening settings each stop LibreOffice:

- **`ProcSubset = "pid"`** hides `/proc/version`, and LibreOffice's launcher exits with `/proc not mounted` without it ([`start.c`](https://github.com/LibreOffice/core/blob/libreoffice-25.8.5.2/desktop/unx/source/start.c#L564)). This PR switches to `"all"`. That exposes system-wide files such as `/proc/cpuinfo` and `/proc/meminfo`, but other users' processes stay hidden (`ProtectProc = "invisible"`), `/proc/sys` stays read-only, and `/proc/kallsyms` and `/proc/kcore` stay hidden (`ProtectKernelTunables`).
- **`SystemCallFilter`** denies `@chown`. `soffice.bin` calls `chown()` when saving its profile and ignores a failure ([`osl_replaceFile`](https://github.com/LibreOffice/core/blob/libreoffice-25.8.5.2/sal/osl/unx/file_misc.cxx#L590-L624)), but systemd's default action kills it with SIGSYS (exit 159). This PR makes the `@chown` group return EPERM instead, the same approach as `nixos/cryptpad`. Every other denied syscall still kills the process. The `~@chown:EPERM` entry has to come after `@privileged`, which also contains `@chown`.

The second commit adds a CSV → PDF conversion to `nixosTests.stirling-pdf`. On nixos-unstable (3ec636362) the test:
- without this change: fails with `/proc not mounted`
- with only the `ProcSubset` change: fails with SIGSYS on `chown`
- with both changes: passes

The passing run also shows that `chown` is the only denied syscall LibreOffice makes during a conversion.

This also affects release-26.05; please add the backport label.

AI disclosure: the investigation, the change and this description were drafted with Claude Code (Claude Opus 5.5), as noted in the commits' `Assisted-by:` trailers. I reviewed the change and the test results before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579508
base-commit: d1b0769a170042c82fc576225815383fb5b1e1fe
