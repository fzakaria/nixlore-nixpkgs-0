From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: fix here-document hang on Darwin
Date: Wed, 09 Sep 2026 10:34:27 +0000
Message-ID: <561560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561560
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once system-wide pipe buffer usage reaches the `maxpipekva` limit of 16 MiB,
macOS caps the capacity of newly created pipes at 512 bytes, so the capacity
bash probes at build time (65536 here) no longer holds. Bash 5.1 and later
write a here-document into a pipe before forking the reader, so on such a
machine a document between 513 and 65536 bytes blocks forever, with no error
message.

Upstream fixed this in the devel branch (commit 03e7298d) after reports in
bug-bash. It is not in an official bash 5.3 patch yet, so this backports the
five hunks that make up the fix, guarded by
`lib.optionals stdenv.hostPlatform.isDarwin` so the `patches` attribute is
unchanged for a Linux host.

Reports upstream:
- https://lists.gnu.org/archive/html/bug-bash/2026-06/msg00126.html
- https://lists.gnu.org/archive/html/bug-bash/2026-07/msg00017.html

Verification on aarch64-darwin, with the machine held at the `maxpipekva`
limit (measured by writing to a fresh non-blocking pipe and seeing it accept
only 512 bytes):

    # bash 5.3.15 as currently packaged
    $ timeout 5 bash -c 'cat <<<"$1" | wc -c' _ "$(head -c 2500 /dev/zero | tr '\0' a)"
    (no output, exit 124)

    # bashNonInteractive built with this patch and postPatch applied
    $ timeout 5 /nix/store/...-bash-5.3p15/bin/bash -c 'cat <<<"$1" | wc -c' _ "$(head -c 2500 /dev/zero | tr '\0' a)"
    2501

`patch -p0` applies to the 5.3 tarball with official patches 001 through 015
without offsets or rejects, and `bash --version` still reports 5.3.15 since
`patchlevel.h` is untouched.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/561560
base-commit: 8c5a2e3922e5c64cd8d324f9d0f3ffd984cf375a
