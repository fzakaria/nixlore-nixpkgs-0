From: "pnorth1" <pnorth1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd: validate resource-control values
Date: Fri, 13 Nov 2026 09:42:45 +0000
Message-ID: <587581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587581
X-GitHub-Login: pnorth1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd logs and then ignores a resource-control value it cannot parse, so `MemoryMax = "13GB"` (the suffix is `G`) leaves the unit with no memory limit. This rejects such values at evaluation time via `checkUnitConfig`, like `assertByteFormat` in `networkd.nix`, and attaches checks to `socketConfig`, `mountConfig` and `sliceConfig`, which had none.

The checks mirror systemd's parsers: `parse_size()` for sizes (base 1024, compound terms like `1G500M` with suffixes in descending order), `parse_permyriad()` for percentages (at most two decimal places, no leading zeros, capped at 100% except `CPUQuota`), and `size[:size]` or `infinity` for byte rlimits, with soft no higher than hard. `0` is rejected where systemd rejects it (`MemoryMax`, `MemoryHigh`, `CPUQuota`, `TasksMax`). Values are checked as `toOption` renders them, so booleans and each list element are checked too. An empty value resets the setting and is accepted.

Not covered: `IO*BandwidthMax` (takes `"<device> <rate>"`) and count/timespan `Limit*` settings.

No in-tree value is rejected (58 values across nixpkgs). Tests are in `pkgs/test/systemd/nixos`.

Written with Claude Code (Claude Opus 5 and 5.5), disclosed via `Assisted-by:` trailers; I reviewed the change and checked the grammars against the systemd sources.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Tested, as applicable:
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Added a release note for a change that can newly fail evaluation.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587581
base-commit: 0fe2d2102a47c8e87b40f62131c8854736fc90fe
