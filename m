From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: match server revision to the published desktop release
Date: Mon, 26 Oct 2026 03:52:55 +0000
Message-ID: <579073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579073
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VS Code 1.142.0's GitHub tag points to `d956e8a6ac5d904486557eea07e1d6bd62a4d36f`, but the published desktop binary uses `6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1`. `update-vscode.sh` takes the server revision from the GitHub tag. This produces a `vscode.vscodeServer` that does not match the packaged desktop. Offline installations that preload this server cannot satisfy the client's request for its own commit. The updater now reads the commit from Microsoft's release metadata for the packaged desktop version. The server revision and hash for 1.142.0 are updated accordingly.

## Reproduction
```bash
NIXPKGS_ALLOW_UNFREE=1 bash <<'SH'
set -euo pipefail

version=$(nix eval --raw -f . vscode.version \
  --apply '(import ./lib).versions.pad 3')
server_rev=$(nix eval --raw -f . vscode.rev)
desktop_rev=$(curl -fsS \
  "https://update.code.visualstudio.com/api/versions/$version/linux-x64/stable" \
  | jq -er .version)

printf 'Server:  %s\nDesktop: %s\n' "$server_rev" "$desktop_rev"
test "$server_rev" = "$desktop_rev"
SH
```
For 1.142.0, this prints:
```text
Server:  d956e8a6ac5d904486557eea07e1d6bd62a4d36f
Desktop: 6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1
```
With the corrected revision and hash, both values are `6d62b1d5dace93a33b3a6d3eca1317bd5e15bcb1` and the comparison succeeds.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579073
base-commit: 5f9880cb30e73e4f8090e9e69acba3b14c0bd5bd
