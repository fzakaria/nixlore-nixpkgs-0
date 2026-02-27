From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nix-gc: deprecate nix.gc.options string type with attribute set
Date: Fri, 27 Feb 2026 17:36:55 +0000
Message-ID: <494884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494884
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    nixos/nix-gc: deprecate nix.gc.options string type with attribute set

    Deprecate the nix.gc.options string type with an attribute set of
    strings as a more general application of the NixOS RFC 42.

 nixos/modules/services/misc/nix-gc.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)
```
This PR upstreams my following quality of life improvement:
```diff
-nix.gc.options = toString (
-  lib.cli.toCommandLineGNU { detachArg = _: true; } { delete-older-than = "30d"; }
-);
+nix.gc.options.delete-older-than = "30d";
```
This PR is stacked on top of the pending PR https://github.com/NixOS/nixpkgs/pull/495240 to leverage its added `detachArg` argument to the `lib.cli.toCommandLineGNU` function.

This PR can be verified with:
```console
$ nix-instantiate --eval --strict -E '
    (import ./nixos/lib/eval-config.nix {
      modules = [({ ... }: { nix.gc.options = "--max-freed $((64 * 1024**3))"; })];
    }).config.systemd.services.nix-gc.script
  '
"exec \\\n  /nix/store/iirndnicd13h4zjr8xwwj8hq2cghpfjn-nix-2.34.8/bin/nix-collect-garbage \\\n  --max-freed $((64 * 1024**3))\n"
$ nix-instantiate --eval --strict -E '
    (import ./nixos/lib/eval-config.nix {
      modules = [({ ... }: { nix.gc.options.max-freed = "$((64 * 1024**3))"; })];
    }).config.systemd.services.nix-gc.script
  '
"exec \\\n  /nix/store/iirndnicd13h4zjr8xwwj8hq2cghpfjn-nix-2.34.8/bin/nix-collect-garbage \\\n  --max-freed $((64 * 1024**3))\n"
```
> [!IMPORTANT]
>
> This PR should be merged after https://github.com/NixOS/nixpkgs/pull/495240, and will remaing in draft mode until then. This PR is already ready for review.

CC: @SuperSandro2000, @Prince213, @isabelroses

## Changelog

### v1: https://github.com/NixOS/nixpkgs/commit/d8db6cc4c4189e159b37dfdaac6d45df54d37974

- Rebase on top of commit 97316317a7cf ("nixos-option: set pname and version (#541940)").
- Increase `lib.oldestSupportedReleaseIsAtLeast` from `2605` to `2611`.
- Replace the rejected `lib.cli.toCommandLineStandardString` convenience function from https://github.com/NixOS/nixpkgs/pull/494876 with the proposed `detachArg` argument for `lib.cli.toCommandLineGNU` from https://github.com/NixOS/nixpkgs/pull/495240.

### v0: https://github.com/NixOS/nixpkgs/commit/69f5dae1335049ae9419b8c4f5b6093815984de7

## Things done

- Built on platform:
  - [X] x86_64-linux
    - The previous verification was done on x86_64-linux.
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494884
base-commit: 97316317a7cfa77b86dc2558875724519bef863f
