From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] treewide: update pnpm_9 to pnpm_10
Date: Mon, 08 Jun 2026 14:30:39 +0000
Message-ID: <529548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529548
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc #529285

These changes were made semi-autonomously by Grok Build in a way so one can quickly cherry pick a commit and bring to their own PRs

The prompt:
```
pnpm 9 is deprecated, eol and it's going to be removed. There are a relevant amount of Nix packages still using it.

For each package using pnpm_9:
- Update pnpm to 10
- Update fetcherVersion to 4
- Update the pnpm fetcher hash (remove it and when running builds change the hash to the new hash)
- If the build fails for a reason outside the fetcher keep going but let me know when you finish

After doing the changes, do one commit per package following the commit message of CONTRIBUTING
```
What I did:
- Asked it to continue when it did the first round but it was incomplete
- Guided it to run all builds into one nix build, instead of one nix build per package, now it essentially watches the build output and updates the hashes as they come and commit
- Took a look on the diffs if there is anything weird

Is it exaustive?
- I told it to skip build failures, like, if the FOD fails for a reason that is not the wrong hash, then skip it.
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/529548
base-commit: 35be3b91d987c4fa45ed5e9e4ff62bc572334632
