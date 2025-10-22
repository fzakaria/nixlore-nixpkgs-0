From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Wed, 22 Oct 2025 13:54:04 +0000
Message-ID: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used this script:
```python
#!/usr/bin/env nix-shell
#!nix-shell -i python3 -p python3

import argparse
import os
import re
from pathlib import Path


RE_PATTERN = re.compile(
    r"^(?P<indent>\s*)(?P<name>[A-Za-z0-9+_.\-]+)\s*=\s*"
    r"(?:"
    r"with\s+(?P<ns_with>python(?:[0-9]+)?(?:Packages|\.pkgs));\s*toPythonApplication\s+(?P<pkg_with>[A-Za-z0-9+_.\-]+)"
    r"|"
    r"(?P<ns_direct>python(?:[0-9]+)?(?:Packages|\.pkgs))\.toPythonApplication\s+(?P=ns_direct)\.(?P<pkg_direct>[A-Za-z0-9+_.\-]+)"
    r");\s*(?:#.*)?$"
)


def by_name_prefix(name: str) -> str:
    if len(name) >= 2:
        return name[:2]
    return (name + "_")[:2]


def build_package_nix_content(python_pkg_name: str, python_namespace: str) -> str:
    return f"""{{ lib, {python_namespace}, ... }}@args:

let
  inherit ({python_namespace}.{python_pkg_name}) override;
in
{python_namespace}.toPythonApplication (
  override (
    removeAttrs args [
      "lib"
      "{python_namespace}"
    ]
    // lib.intersectAttrs (lib.functionArgs override) args
  )
)
"""


def find_matches(lines):
    for idx, line in enumerate(lines):
        m = RE_PATTERN.match(line)
        if not m:
            continue
        yield idx, m


def ensure_package_file(
    repo_root: Path,
    attr_name: str,
    python_pkg_name: str,
    python_namespace: str,
    apply: bool,
    overwrite_existing: bool,
) -> Path:
    prefix = by_name_prefix(attr_name)
    dest_dir = repo_root / "pkgs" / "by-name" / prefix / attr_name
    dest_dir.mkdir(parents=True, exist_ok=True)
    dest_file = dest_dir / "package.nix"
    if apply:
        desired = build_package_nix_content(python_pkg_name, python_namespace)
        if dest_file.exists():
            if overwrite_existing:
                dest_file.write_text(desired)
        else:
            dest_file.write_text(desired)
    return dest_file


def process(
    repo_root: Path,
    apply: bool,
    only: set[str] | None,
    allow_name_mismatch: bool,
    overwrite_existing: bool,
) -> int:
    all_packages = repo_root / "pkgs" / "top-level" / "all-packages.nix"
    if not all_packages.exists():
        raise SystemExit(f"File not found: {all_packages}")

    original = all_packages.read_text().splitlines(keepends=True)

    changes = []
    delete_indices: set[int] = set()
    for idx, match in find_matches(original):
        name = match.group("name")
        if match.group("ns_with"):
            ns = match.group("ns_with")
            pkg = match.group("pkg_with")
        else:
            ns = match.group("ns_direct")
            pkg = match.group("pkg_direct")

        if ns.endswith(".pkgs"):
            ns = ns.replace(".pkgs", "Packages")
        if only and name not in only:
            continue
        if not allow_name_mismatch and name != pkg:
            continue
        dest_file = ensure_package_file(
            repo_root, name, pkg, ns, apply, overwrite_existing
        )
        delete_indices.add(idx)
        changes.append((idx + 1, name, pkg, dest_file))  # 1-based line numbers for display

    if apply and changes:
        # Remove the identified lines entirely (no blank placeholders)
        modified = [line for i, line in enumerate(original) if i not in delete_indices]
        all_packages.write_text("".join(modified))

    # Report
    if not changes:
        print("No eligible python3Packages.toPythonApplication entries found.")
    else:
        action = "Would migrate & delete" if not apply else "Migrated & deleted"
        for line_no, name, pkg, dest in changes:
            suffix = "" if name == pkg else f" (python package: {pkg})"
            print(f"{action}: {name}{suffix} (line {line_no}) -> {dest}")
    return 0


def main():
    parser = argparse.ArgumentParser(
        description=(
            "Migrate lines of the form 'name = with pythonNNPackages; toPythonApplication name;'\n"
            "from pkgs/top-level/all-packages.nix into pkgs/by-name/<pr>/<name>/package.nix and\n"
            "delete the corresponding line in all-packages.nix (by-name is auto-included).\n"
            "Default is a dry run."
        )
    )
    parser.add_argument(
        "--apply",
        action="store_true",
        help="Write changes to disk (create package.nix files and edit all-packages.nix).",
    )
    parser.add_argument(
        "--only",
        nargs="*",
        help="Limit migration to the given attribute names (space-separated).",
    )
    parser.add_argument(
        "--allow-name-mismatch",
        action="store_true",
        help=(
            "Migrate entries even when attribute name differs from the python package name. "
            "The by-name path uses the attribute name; the package.nix content references the python package."
        ),
    )
    parser.add_argument(
        "--overwrite-existing",
        action="store_true",
        help=(
            "If a destination package.nix already exists, overwrite it with the canonical content."
        ),
    )
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parent
    only = set(args.only) if args.only else None
    raise SystemExit(
        process(
            repo_root,
            args.apply,
            only,
            args.allow_name_mismatch,
            args.overwrite_existing,
        )
    )


if __name__ == "__main__":
    main()
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454559
base-commit: 08a05050f9480075a76fc8556c894365b2e2352c
