From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] deno: keep denort in a separate output
Date: Wed, 24 Jun 2026 09:25:38 +0000
Message-ID: <534873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534873
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`deno compile` embeds a stripped runtime, denort, into the standalone binaries it produces. We were already building it, but deleting it in `postInstall`:

 ```nix                                                                                                                        
# Remove non-essential binaries like denort and test_server                                                                 
find $out/bin/* -not -name "deno" -delete                                                                                   
 ```This was from #110156 (2021), when deno had no way to be pointed at a pre-existing denort and would always try to download `denort-<target>.zip`. deno now honors `DENORT_BIN` (and discovers a denort placed next to the deno binary, denoland/deno#27052), so we can now keep it in a dedicated denort output.

Downstream `deno compile` builds can then run fully offline:
```nix                                                                                                                        
DENORT_BIN = "${deno.denort}/bin/denort";                                                                                   
```
This partially supersedes #445232, which tried to make this change, but bundled an esbuild test change that's failing for a reason unrelated to this. Also, I opted to use denort as the output name over rt because that's deno's own term for it.

cc @06kellyjac @ofalvai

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
GitHub: https://github.com/NixOS/nixpkgs/pull/534873
base-commit: 6787df6881284e5bdaff5e727c073bac308c8270
