From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/84] maven: 3.9.16 -> 3.10.0
Date: Mon, 19 Oct 2026 11:49:28 +0000
Message-ID: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on top of #569260 and adds `mvnHash` updates for all affected packages.
`mvnHash` needs to be updated for most packages each time the maven version is bumped, because maven ships default versions for some of the core plugins. A project that does not explicitly declare all plugin versions will therefore have those plugins defined by the Maven version running the build. Since `mvnHash` captures all dependencies, including plugins, `mvnHash` has to be updated.

Since it's quite tedious to update the `mvnHash` for each affected package, I added a Python script that does the following:

1. finds all affected packages by searching for `buildMavenPackage` and `mvnHash`
2. figures out the nix attribute for those files, with a manual curated list for those where it's not possible to derive it automatically
3. Replaces `mvnHash` with a fake hash
4. Runs `nix-build` for that package and parses the `specified` / `got` log lines
5. write the correct hash back into `mvnHash`
6. optionally commits the file back

The script, while helpful isn't perfect. There are some packages that manage multiple mvnHashes, one per system (e.g. tika) and other packages don't use `maven.buildMavenPackage` at all, but instead handroll a dependency FOD (e.g. graphhopper). The script does a best effort in finding and reporting those. It get's about 90% of the job done, the rest has to be updated manually.

Last but not least, two packages did not build anymore, because they had duplicate entries in their POM which used to be a warning, but become an error in Maven 3.10.0. I added patches to fix those POMs.

**AI Disclosure**

I used OpenCode with GLM-5.3-Flash to write the Python script and generate the two patches. I then ran the script myself which updated all the hashes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575970
base-commit: 67d6cddde31b1c04525a0cb0aa7b142e4ee23128
