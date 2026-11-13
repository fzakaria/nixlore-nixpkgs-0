From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter-grammars.tree-sitter-markdown{,-inline}: update scripts update wrong hashes
Date: Fri, 13 Nov 2026 13:33:23 +0000
Message-ID: <587680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587680
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The update script for `tree-sitter-grammars.tree-sitter-markdown` will update the hash and version of that package, but also the hash _and not the version_ of `tree-sitter-grammars.tree-sitter-markdown-inline`, and vice versa.

This results in PRs like #578281 and #578282, with corresponding commits 56aed46fdaf510aa047da031e408804dedf239dd and e978ff3ca30cddfce035e58ae749f1c265d39047, where merging either of these would cause potential build failures for the other, but because of the nature of FOD hashes, I'm not sure the build failures would be obvious or consistent, which I expect explains why both PRs were successfully built by @r-ryantm, but failed for @yzhou216 in their comments on each PR.

### Steps to reproduce

1. Copy the reproducer flake below into a `flake.nix`.
2. Run `nix run`.
    - Optionally, if you already have a Nixpkgs checkout, `nix run . -- --reference <path-to-checkout>` will make the `git clone` stage a bit quicker.
3. Note the diff output includes an update to the version and hash for `tree-sitter-markdown`, and also to the hash (and only the hash) for `tree-sitter-markdown-inline`.
6. Note the source build step fails.

### Minimal reproducer
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?rev=901c54c08bdc20e00c2b3c73716b97497b1b3c74";
  };

  outputs = { nixpkgs, self }: {
    packages = builtins.mapAttrs (
      system: pkgs:
      let
        lib = nixpkgs.lib;
      in
      {
        default = pkgs.writeShellApplication {
          name = "repro.sh";
          runtimeInputs = with pkgs; [
            coreutils
            gitMinimal
          ];
          text = break ''
            git_clone_extra_args=()
            while (( $# > 0 )); do
                case "$1" in
                    --reference)
                        git_clone_extra_args+=("--reference=$2")
                        shift 2
                        ;;
                    --reference=*)
                        git_clone_extra_args+=("$1")
                        shift
                        ;;
                    *)
                        printf 'Unexpected argument: %q\n' "$1" >&2
                        exit 64
                        ;;
                esac
            done

            # Make a temporary directory.
            tmpdir="$(mktemp -d)"

            # Clone Nixpkgs into that temporary directory at the same revision
            # as in the nixpkgs input.
            git clone \
                --depth=1 \
                --revision=${lib.escapeShellArg nixpkgs.rev} \
                "''${git_clone_extra_args[@]}" \
                https://github.com/NixOS/nixpkgs \
                "$tmpdir"

            # Enter the Nixpkgs clone directory.
            cd -- "$tmpdir"

            # Run the update script for
            # tree-sitter-grammars.tree-sitter-markdown.
            nix-build -A nix-update
            ./result/bin/nix-update \
                --use-update-script \
                --commit \
                tree-sitter-grammars.tree-sitter-markdown

            # Show the generated commit: it'll correctly update both version and
            # hash for tree-sitter-markdown, but will incorrectly also update the
            # hash for tree-sitter-markdown-inline.
            git show

            # Build tree-sitter-markdown-inline.src and show it fails at the
            # check.
            nix-build -A tree-sitter-grammars.tree-sitter-markdown-inline.src
            nix-build -A tree-sitter-grammars.tree-sitter-markdown-inline.src --check
          '';
        };
      }
    ) nixpkgs.legacyPackages;
  };
}
```
### Expected behaviour

Running the update script will only update the specified package definition, and not some other package defined in the same file and with source from the same repository.

**Or**, less good IMO but still acceptable, running the update script for either package will consistently update both `tree-sitter-markdown` and `tree-sitter-markdown-inline`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/5g4bbask5q5z4kr3k81s1nd3740mb8a9-source`

### Notify maintainers

@uncenter @amaanq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587680
