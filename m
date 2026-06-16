From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate trivial overrides to by-name
Date: Tue, 16 Jun 2026 06:09:42 +0000
Message-ID: <532199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532199
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrate all trivial overrides defined in `all-packages.nix` to by-name. Initially migrated via AI-generated script, which is included below, and then manually looked over for any issues.

Migration script
```
#!/usr/bin/env bash
set -euo pipefail

INPUT="pkgs/top-level/all-packages.nix"
TMPFILE=$(mktemp)

while IFS= read -r line; do
    if [[ "$line" =~ ^[[:space:]]{2}([a-zA-Z0-9_-]+)[[:space:]]*=[[:space:]]*(.+\.override[[:space:]]*\{[^}]+\})[[:space:]]*\;[[:space:]]*$ ]]; then
        pkg_name="${BASH_REMATCH[1]}"
        override_expr="${BASH_REMATCH[2]}"
        base_pkg="${override_expr%%.override*}"

        prefix="${pkg_name:0:2}"
        dir="pkgs/by-name/${prefix}/${pkg_name}"
        outfile="${dir}/package.nix"

        if [[ -e "$outfile" ]]; then
            echo "Skipping (exists): $outfile"
            printf '%s\n' "$line" >> "$TMPFILE"
            continue
        fi

        mkdir -p "$dir"
        cat > "$outfile" <<NIXEOF
{
  ${base_pkg},
}:

${override_expr}
NIXEOF
        echo "Created: $outfile"
        # Line is dropped by not writing it to TMPFILE
    else
        printf '%s\n' "$line" >> "$TMPFILE"
    fi
done < "$INPUT"

mv "$TMPFILE" "$INPUT"
```
TLDR: Migrates every line in all-packages.nix that appears to override a package and be top-level. The script had issues with these packages, which I have manually fixed up: `enableDebugging`, `arcan-wrapped`, `bogofilter-db`, `bogofilter-sqlite`, `highfive-mpi`, `jackmix_jack1`, `luabind_luajit`, `mkShellNoCC`, `rstudioServerWrapper`, `libxc`. By far the most common issue was just that the script assumed no other packages were being imported, but there was one case where a function got improperly migrated.

I believe this PR should be ready to merge, provided that evaluation succeeds and no rebuilds/additions/deletions are reported. I don't think there can be any breakage if that's the case (famous last words?). For extra assurance, a quick skim of the diff is pretty easy.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532199
base-commit: a83146f533cfa5dd91cec7f9f1301bc34592ca11
