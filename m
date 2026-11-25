From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.canopen: disable flaky timing tests
Date: Wed, 25 Nov 2026 00:01:36 +0000
Message-ID: <592744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592744
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable six canopen tests that fail at random under CPU load. They use 10-50 ms `threading.Timer` delays, or a 10 ms SDO `RESPONSE_TIMEOUT`, against waits of 0.1 s or less. The other 165 tests still run.

nix-community/zephyr-nix sets `doCheck = false` on canopen for this reason ("fragile timing assumptions"). With this change, it can drop that override.

Evidence (canopen 2.4.1, Python 3.14, x86_64-linux, 24 cores):

- No load: 10 of 10 pytest runs pass.
- pytest pinned to one core (`taskset -c 0`, `nice 10`) with `stress-ng --cpu 96`: 15 of 100 runs fail, always in these tests:

  | Test | Failures |
  |---|---|
  | `test_nmt_master_on_heartbeat` (subtests) | 8 |
  | `test_emcy_consumer_wait` | 4 |
  | `test_nmt_master_wait_for_bootup` | 3 |
  | `test_nmt_master_on_heartbeat_initialising` | 1 |
  | `test_nmt_master_on_heartbeat_unknown_state` | 1 |
  | `test_sdo_block_upload_retransmit` | 1 |

- `nix-store --realise --check --cores 1` with 96 and 240 stress-ng workers: 60 of 60 builds passed before and after the change. The scheduler gives the sandboxed build a fair share of CPU on this host, so this setup does not reproduce the failure. The single-core, low-priority runs above are closer to a busy builder.

There is no upstream release after 2.4.1, and upstream master tests use the same timing. I found no upstream issue for this.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the investigation, wrote the change, and drafted this description. The commit has an `Assisted-by:` trailer.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592744
base-commit: 8614c4ae2a5662079c5cbe372674879bbcf805e3
