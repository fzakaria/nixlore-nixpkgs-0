From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate trivial overrides to by-name
Date: Tue, 16 Jun 2026 07:48:31 +0000
Message-ID: <532221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532221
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

        # Skip if base_pkg is not a simple identifier
        if [[ "$base_pkg" =~ [^a-zA-Z0-9_-] ]]; then
            echo "Skipping (complex base): $line"
            printf '%s\n' "$line" >> "$TMPFILE"
            continue
        fi

        override_inner="${override_expr#*.override \{ }"
        override_inner="${override_inner% \}}"

        mkdir -p "$dir"
        cat > "$outfile" <<NIXEOF
{
  ${base_pkg},
  ...
}@args:

${base_pkg}.override (
  {
    ${override_inner}
  }
  // removeAttrs args [ "${base_pkg}" ]
)
NIXEOF
        echo "Created: $outfile"
    else
        printf '%s\n' "$line" >> "$TMPFILE"
    fi
done < "$INPUT"

mv "$TMPFILE" "$INPUT"
```
TLDR: Migrates every line in all-packages.nix that appears to override a package and be top-level. The only issues were that the script assumed no other packages were being imported, which I manually went through and fixed as well as that it tried to move stdenvNoCC.

I believe this PR should be ready to merge, provided that evaluation succeeds and no rebuilds/additions/deletions are reported. I don't think there can be any breakage if that's the case (famous last words?). For extra assurance, a quick skim of the diff is pretty easy.

The extra structure within the package.nix files is necessary for reasons I explained in a recent comment, so I'll just copy/paste that here:

> Take this trivial override in all-packages.nix:
>
> ```
>  lightdm_qt = lightdm.override { withQt5 = true; };
>```
>When the user references `pkgs.lightdm_qt`, they are directly interacting with the callPackage of the original `lightdm`. Thus, the user is capable of making their own changes because overrides can be chained indefinitely.
>
>A naive expression of this in by-name land would be like this:
>```
># pkgs/by-name/lightdm_qt/package.nix
>{
>  lightdm,
>}:
>
>lightdm.override { withQt5 = true; }
>```
>However, this blocks the user from overriding via these packages. This is because of the callPackage implicit to the by-name structure: any .overrides land on the parameters of the package.nix file, not of the statement that it generates.

Thus, this method is necessary when migrating to avoid breaking users who do `alias.override {}`. Put simply, this method passes through extra parameters given through overriding to the original package statement.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/532221
base-commit: d5cc6833999746cffdfe0598f7bc801a57b887a9
