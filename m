From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Tue, 15 Sep 2026 16:08:50 +0000
Message-ID: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update Ghidra from 12.1.2 to 12.1.4** by updating the source release and bundled dependency cache to match the newest version.
RESOLVES: #563558
<hr>

### Fix reproducible issue:
<table>
<tr><td>JavaHelp files</td><td>IDENTICAL &amp; MERGED</td></tr>
</table>
<hr>

### Tested by running:

`nix-build -A ghidra`
`nix-build -A ghidra-extensions.ghidra-delinker-extension`
`nix-build -A ghidra-extensions.kaiju`
`nix-build -A ghidra-extensions.reva`
`nixpkgs-review rev HEAD -p ghidra -p ghidra-bin`

Reproduce test:
```bash
nix build .#ghidra --print-build-logs
set GHIDRA_OUT (nix path-info .#ghidra)
set GHIDRA_DRV (nix-store -q --deriver "$GHIDRA_OUT")

echo "$GHIDRA_OUT"
echo "$GHIDRA_DRV"

nix-store --realise "$GHIDRA_DRV" --check -K
```
Diff: https://github.com/NixOS/nixpkgs/compare/master...kaayzouee:update-ghidra-version:master

Ghidra 12.1.3 and 12.1.4 include several bug fixes and security fixes.
**Upstream changelog:** https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.1.4_build/Ghidra/Configurations/Public_Release/src/global/docs/ChangeHistory.md

cc: @vringar

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563623
base-commit: 088e085239ba99c34af1215dc3028d0fb9aa2a9a
