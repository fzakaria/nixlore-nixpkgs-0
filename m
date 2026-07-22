From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 22 Jul 2026 15:57:00 +0000
Message-ID: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This engine is unmaintained upstream for over a decade. It also depends on GTK2 which is going away.

https://gitlab.gnome.org/Archive/murrine

This also removes all reverse dependencies, which are all themes.

cc @amadaluzia  @alexarice @corbinwunderlich @fpletz @fufexan @gvolpe @mkg20001 @romildo @sauyon @VergeDX @dretyuiop @Icy-Thought @iynaix @lovesegfault @luftmensch-luftmensch  @moni-dz @simonvandel  @tadfisher @zoedsoupe @jakedevs

Part of https://github.com/NixOS/nixpkgs/issues/410814
```sh
#!/usr/bin/env bash
set -euo pipefail

rg -l 'gtk-engine-murrine' pkgs/by-name | sort | while read -r package; do
    dir=$(dirname "$package")
    attr=$(basename "$dir")

    [[ "$attr" == "gtk-engine-murrine" ]] && continue

    git rm -r "$dir"
    ./add-throw.py "$attr"

    git add pkgs/top-level/aliases.nix

    git commit \
      -m "$attr: remove" \
      -m "Depends on gtk-engine-murrine, which is being removed from nixpkgs."
done
```
```python
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p keep-sorted

from pathlib import Path
from subprocess import run
import sys

attr = sys.argv[1]

aliases = Path("pkgs/top-level/aliases.nix")
lines = aliases.read_text().splitlines()

marker = "# keep-sorted start case=no numeric=yes block=yes"

insert_after = next(i for i, line in enumerate(lines) if marker in line)

entry = f'  {attr} = throw "{attr} has been removed because it depended on gtk-engine-murrine."; # Added 2026-07-22'

lines.insert(insert_after + 2, entry)

aliases.write_text("\n".join(lines) + "\n")

run(
    ["keep-sorted", str(aliases)],
    check=True,
)
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/544598
base-commit: 3b1e34cd67960fadb0c56b992d30c62b4ec7b8ca
