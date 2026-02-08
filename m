From: "onethirtyfive" <onethirtyfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: fails on git deps containing Cargo.toml files requiring nightly
Date: Sun, 08 Feb 2026 05:47:58 +0000
Message-ID: <488218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488218
X-GitHub-Login: onethirtyfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`fetch-cargo-vendor` scans every `Cargo.toml` inside git dependencies and runs `cargo metadata` on each to locate the crate’s manifest. If any of those manifests use unstable Cargo features (e.g., `artifact = ...` requiring `-Z bindeps`), `cargo metadata` fails on stable and the entire vendor step fails.

This currently blocks building codex 0.98.0 because a git dependency contains an example manifest that uses `artifact = "bin"`: https://github.com/bazelbuild/rules_rust/blob/52feb406b5de27d815e1763c0942a6737654aea9/examples/crate_universe/cargo_bindeps/Cargo.toml#L11

I’m new to Rust; corrections welcome.

### Steps to reproduce

  Steps to reproduce

  1. Save the Nix expression below as repro.nix.
  2. Run: nix build -f ./repro.nix
  3. Observe `fetch-cargo-vendor` failing with `artifact = … requires -Z bindeps` while scanning manifests.

  Minimal Nix expression
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.rustPlatform.buildRustPackage rec {
  pname = "codex";
  version = "0.98.0";

  src = pkgs.fetchFromGitHub {
    owner = "openai";
    repo = "codex";
    tag = "rust-v0.98.0";
    hash = "sha256-rP5Qo70n5lNrdR6ycE63VObLwcMNRlk8sY/kuJ4Qw9Y=";
  };

  sourceRoot = "${src.name}/codex-rs";

  # below hash accurate as of time of writing
  cargoHash = "sha256-DTLC+s9OfWXkjK2Ab5RKPxRB5SfWNqDLA38jvcraZvg=";

  doCheck = false;
}
```
### Expected behaviour

codex 0.98.0 installs

### Screenshots

_No response_

### Relevant log output
```console
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/regex-syntax-0.8.8
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/reqwest-0.12.28
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/resolv-conf-0.7.6
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/ring-0.17.14
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/rmcp-0.12.0
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/rmcp-macros-0.12.0
codex> Unpacking to /nix/store/44n00cv6c45s3bx5wbf2xs72rg9l7pa3-codex-0.98.0-vendor/rsa-0.9.10
codex> warning: virtual workspace defaulting to `resolver = "1"` despite one or more workspace members being on edition 2021 which implies `resolver = "2"`
codex>   |
codex>   = note: to keep the current resolver, specify `workspace.resolver = "1"` in the workspace root's manifest
codex>   = note: to use the edition 2021 resolver, specify `workspace.resolver = "2"` in the workspace root's manifest
codex>   = note: for more details see https://doc.rust-lang.org/cargo/reference/resolver.html#resolver-versions
codex> error: failed to parse manifest at `/nix/store/h6pckmr7pk7g47vss7lyswrsv77q9brc-codex-0.98.0-vendor-staging/git/b56cbaa8465e74127f1ea216f813cd377295ad81/examples/crate_universe/cargo_bindeps/Cargo.toml`
codex>
codex> Caused by:
codex>   `artifact = …` requires `-Z bindeps` (hyperfine)
codex> Traceback (most recent call last):
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 381, in <module>
codex>     main()
codex>     ~~~~^^
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 377, in main
codex>     subcommand_func()
codex>     ~~~~~~~~~~~~~~~^^
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 369, in <lambda>
codex>     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(args[0]), out_dir=Path(args[1]), exclude_globs=exclude_globs)
codex>                              ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 322, in create_vendor
codex>     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir, exclude_globs)
codex>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 257, in copy_and_patch_git_crate_subtree
codex>     crate_manifest_path = find_crate_manifest_in_tree(git_tree, crate_name, exclude_globs)
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 194, in find_crate_manifest_in_tree
codex>     res = try_get_crate_manifest_path_from_mainfest_path(manifest_path, crate_name)
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 178, in try_get_crate_manifest_path_from_mainfest_path
codex>     metadata = get_manifest_metadata(manifest_path)
codex>   File "/nix/store/64hi8214hf58ydwfvpcq166rg2xjdri0-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 173, in get_manifest_metadata
codex>     output = subprocess.check_output(cmd)
codex>   File "/nix/store/2nkqfnrdl76009xa0mv0xdk937fxc913-python3-3.13.11-env/lib/python3.13/subprocess.py", line 472, in check_output
codex>     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
codex>            ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
codex>                **kwargs).stdout
codex>                ^^^^^^^^^
codex>   File "/nix/store/2nkqfnrdl76009xa0mv0xdk937fxc913-python3-3.13.11-env/lib/python3.13/subprocess.py", line 577, in run
codex>     raise CalledProcessError(retcode, process.args,
codex>                              output=stdout, stderr=stderr)
codex> subprocess.CalledProcessError: Command '['cargo', 'metadata', '--format-version', '1', '--no-deps', '--manifest-path', '/nix/store/h6pckmr7pk7g47vss7lyswrsv77q9brc-codex-0.98.0-vendor-staging/git/b56cbaa8465e74127f1ea216f813cd377295ad81/examples/crate_universe/cargo_bindeps/Cargo.toml']' returned non-zero exit status 101.
error: builder for '/nix/store/9snkymiw1q8bsmvxrwcfn32bmg94i7j2-codex-0.98.0-vendor.drv' failed with exit code 1;
```
### Additional context

I plan to submit a PR that adds support for exclusion of globs during the manifest search.

Also, this could be a red herring, but Python's filesystem traversal may be nondeterministic--there were times it failed on different `Cargo.toml` files for me, but I can't completely rule out that it wasn't something external like the nixpkgs version I used for different builds. Surfacing this in case maintainers want me to sort the manifest filepaths in `fetch-cargo-vendor-util`.

I hope this isn't a dupe--I did look.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source`

### Notify maintainers

@TomaSajt
@malob
@delafthi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488218
