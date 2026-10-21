From: "FFX3" <FFX3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.buildLayeredImage: isolate fakeRootCommands in subshell
Date: Wed, 21 Oct 2026 13:44:46 +0000
Message-ID: <576840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576840
X-GitHub-Login: FFX3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`fakeRootCommands` and the subsequent `tar` command run in the same shell. If `fakeRootCommands` contains a `cd`, the working directory change leaks to `tar`, causing it to pack from the wrong directory and produce a broken image layout.

## The bug
```nix
fakeRootCommands = ''
  cd /app
  touch marker.txt
'';
```
Results in /app contents being placed at / instead of /app. The image may be missing /bin entirely.

Full example flake, how I tested my fix.
```nix
{
  description = "Demonstrates cd bug in dockerTools.buildLayeredImage";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.nixpkgs-patched.url = "github:FFX3/nixpkgs/a37719854bfe6c28e30fab23b78150f824a3ad8e";

  outputs = { self, nixpkgs, nixpkgs-patched }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      patchedPkgs = nixpkgs-patched.legacyPackages.${system};
    in {
      packages.${system} = {
        # BUG: cd in fakeRootCommands breaks the image layout
        # The tar runs from /app instead of /, so /app contents become /
        broken = pkgs.dockerTools.buildLayeredImage {
          name = "cd-bug-broken";
          tag = "latest";

          contents = [
            pkgs.coreutils
            pkgs.dockerTools.binSh
            (pkgs.runCommand "app-dir" {} ''
              mkdir -p $out/app
              echo "hello" > $out/app/test.txt
            '')
          ];

          enableFakechroot = true;

          fakeRootCommands = ''
            cd /app
            touch marker.txt
          '';

          config = {
            WorkingDir = "/app";
            Env = [ "PATH=/bin" ];
          };
        };

        # WORKAROUND: subshell isolates the cd
        working = pkgs.dockerTools.buildLayeredImage {
          name = "cd-bug-working";
          tag = "latest";

          contents = [
            pkgs.coreutils
            pkgs.dockerTools.binSh
            (pkgs.runCommand "app-dir" {} ''
              mkdir -p $out/app
              echo "hello" > $out/app/test.txt
            '')
          ];

          enableFakechroot = true;

          fakeRootCommands = ''
            (cd /app && touch marker.txt)
          '';

          config.WorkingDir = "/app";
        };

        # FIXED: uses patched dockerTools, cd without subshell now works
        fixed = patchedPkgs.dockerTools.buildLayeredImage {
          name = "cd-bug-fixed";
          tag = "latest";

          contents = [
            pkgs.coreutils
            pkgs.dockerTools.binSh
            (pkgs.runCommand "app-dir" {} ''
              mkdir -p $out/app
              echo "hello" > $out/app/test.txt
            '')
          ];

          enableFakechroot = true;

          fakeRootCommands = ''
            cd /app
            touch marker.txt
          '';

          config.WorkingDir = "/app";
        };
      };
    };
}

```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576840
base-commit: 9383f6adb67353305a158742eef66b9607df512a
