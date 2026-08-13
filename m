From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cook-cli: re-add server
Date: Thu, 13 Aug 2026 16:55:03 +0000
Message-ID: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm sorry i didn't test the `server` feature while doing #551483

It is now behind a `Cargo` `feature` since https://github.com/cooklang/cookcli/issues/369

I didn't check this line

https://github.com/NixOS/nixpkgs/blob/0e251e24a4f24e036a084b6b4b2d2491af4167f4/pkgs/by-name/co/cook-cli/package.nix#L26

This PR re-add all default features but `self-update`

I also added `cook-cli-minimal` to have the package with no default feature at all

I don't know if it is better to have `cook-cli-minimal` or `cook-cli-full` ;
Which one should be the default `cook-cli` ?

Stuff i have checked :
```sh
# tested the minimal with build
nix-build -A cook-cli-minimal # took ~6m
/nix/store/q0yqj269vw2frlfwqkhs69qkxzxgy6q8-cook-cli-0.33.0/bin/cook build web \
    --base-path="$RECIPES_PATH" \
    --base-url="$OUTPUT_BASE_URL" \
    --lang="$LANG" \
    --sitemap="$OUTPUT_BASE_URL" \
    --repo-url="https://gitlab.com/pinage404/moku" \
    --compress \
    "$OUTPUT_BASE_PATH"

# test the full with server and build
nix-build -A cook-cli # took ~15m 😴
/nix/store/m1zlsliwlxl61275z68iffvk3nfsybin-cook-cli-0.33.0/bin/cook server ./Recettes/
/nix/store/m1zlsliwlxl61275z68iffvk3nfsybin-cook-cli-0.33.0/bin/cook build web \
    --base-path="$RECIPES_PATH" \
    --base-url="$OUTPUT_BASE_URL" \
    --lang="$LANG" \
    --sitemap="$OUTPUT_BASE_URL" \
    --repo-url="https://gitlab.com/pinage404/moku" \
    --compress \
    "$OUTPUT_BASE_PATH"
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552347
base-commit: ea49258c9762f3fb884bb369481be04fd0c1265c
