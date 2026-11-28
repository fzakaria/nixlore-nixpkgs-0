From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] palp: change options, fix meta attributes
Date: Sat, 28 Nov 2026 21:23:28 +0000
Message-ID: <594727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594727
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #592828, I added a way to build all the dimensions for PALP, but I noticed today that both packages that use it (Macaulay2 and Sage) build all the dimensions anyway.  This is also the way it's packaged elsewhere (like [the Debian build](https://packages.debian.org/trixie/amd64/palp/filelist)), and I don't think there's much of a use case for building the individual dimensions anymore[^1] (it used to be that the build was much simpler, taken one dimension at a time, but now there is one target to build all of them).  The relevant Macaulay2 tests (command below) passed:
```bash
/nix/store/6fnfgc25p44njsnd5ffn9mqalf0flkqa-macaulay2-1.26.11 -q --silent <<< 'check("PALPInterface")'
```
I tried to isolate the relevant Sage (built with `requireSageTests = false` for my sanity) tests with:
```bash
/nix/store/r8lg2x19p9gbw23bsw8yvnfdnh1a8i15-sage-10.9/bin/sage -t $(grep -ilR 'palp' $(find /nix/store/4clcwnjdlwx4fn0c6csgq2v9r7cqrlrr-sage-src-10.9 -name '*.py'))
```
and all these tests passed as well.  I wrapped all of these into one commit to avoid breaking any of the involved packages at a specific commit, but I'm not against splitting the changes.

I also tacked on a couple of changes to the meta attributes.  The license change comes from [COPYING](https://gitlab.com/stringstuwien/PALP/-/blob/v2.21/COPYING).

[^1]: I replaced the `dimensions` option with `defaultDimension`, which now only affects the target of the symlink of the resulting default executables, although this is basically always assumed to be `6`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594727
base-commit: 9f32afd6a7377564024100b6b074bbe4453ba1c2
