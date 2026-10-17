From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlBuildExtension: remove references in bitcode files
Date: Sat, 17 Oct 2026 13:44:22 +0000
Message-ID: <575268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575268
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some extensions compile their JIT bitcode with debug info: postgis passes autoconf's default CFLAGS ("-g -O2") through PG_CPPFLAGS, and pg_textsearch hard-codes -g there. The DIFile entries then reference headers in clang-wrapper, glibc-dev, postgresql-dev and other -dev outputs, pulling the whole LLVM toolchain into the runtime closure. Native objects are stripped, but the bitcode is not.

PostgreSQL already runs nuke-refs on its own bitcode, so do the same for extensions. SQL-only extensions have no lib/, hence the check.

On x86_64-linux with PostgreSQL 18, this shrinks the closure of postgis from 2.8 GiB to 654 MiB and of pg_textsearch from 2.4 GiB to 40 MiB. JIT inlining from the processed postgis bitcode was verified to still work.

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575268
base-commit: bec2e82c576c891dd3bd04529023e1c3777b8780
