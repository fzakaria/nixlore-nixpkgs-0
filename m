From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] epson_201310w: keep the resource file name relative in the PPD
Date: Wed, 30 Sep 2026 17:08:24 +0000
Message-ID: <568735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568735
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every print job to an Epson L120 through `EPSON_L120.ppd` ends in `Filter failed`, and the printer prints nothing.

`postFixup` replaces `Epson_201310w.1.data` in the PPD with `$out/resource/Epson_201310w.1.data`. The filter prefixes its own resource directory to this value, so it tries to open `$out/resource/$out/resource/Epson_201310w.1.data`. `strace` shows the failed `openat`. The filter then exits with status 1 after it wrote only the job header.

This change keeps the bare file name that Epson's PPD has. The watermark paths still get the store path, because the filter reads them as they are.

Tested on an Epson L120 over USB with CUPS 2.4.19: a PDF page prints correctly through the fixed PPD. The PPD that this change builds is identical to the tested one, except for the store path.

cc @nukdokplex

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

*Assisted-by: Claude Code (claude-opus-5-5), disclosed separately from the commit per the automation/AI policy. The diagnosis, the build and the test print above were done on my own machine, and I have reviewed both the change and this summary.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568735
base-commit: a9d714f3f0a2dc288164f186856713ae03104862
