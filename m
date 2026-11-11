From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Wed, 11 Nov 2026 18:20:37 +0000
Message-ID: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This is a rather large PR that completely overhauls the Burp Suite package, which I have been using locally for some months already.

The main objective of this PR is to get rid of the `buildFHSenv` and move to a more idiomatic version without it.

The FHS was only needed to enable the use of the bundled Chromium instance for proxying web requests.
This has historically lead to issues, as the FHS list of chromium dependencies was just plain wrong or not in sync (see: https://github.com/NixOS/nixpkgs/pull/487424 https://github.com/NixOS/nixpkgs/issues/351081 https://github.com/NixOS/nixpkgs/issues/338013).
The FHS usage also prevented the build of the package on darwin, as it is not supported on the platform. (https://github.com/NixOS/nixpkgs/issues/544950)
Another issue derived from that is that it currently not possible to use wordlists, as they are not mounted inside the FHS filesystem, see: https://github.com/NixOS/nixpkgs/pull/486993

This PR fixes all of these issues by replacing the bundled chromium version with a symlink to the chromium nixpkgs package on x86_64-linux and aarch64-linux (Note: there is currently no chromium version for aarch64-darwin).

### Burp Suite Flow
Getting this to work required some trial and error and a bit of reverse engineering of Burp Suite's startup process.

This is the flow that is executed when starting Burp Suite:
1. Enumeration of the platform type
2. Lookup in chromium.properties to get the corresponding chromium version
3. Check if the version was already extracted into `~/.BurpSuite/burpbrowser`
4. Check if the chrome executable in the bundled version has ELF magic bytes
5. Extraction of the files from the ZIP archive into `~/.BurpSuite/burpbrowser`, using the information provided by manifest.properties.
6. Verification of each extracted file via the corresponding mainfest.properties entry

The manifest.properties file contains one entry per file, following this format:
```
$filename:$size;$md5;exe;False;null
```
The PR takes advantage of this mechanism by generating a compatible manifest.properties file for the nixpkgs Chromium wrapper and replacing the bundled Chromium archive with the generated one. This allows Burp Suite to go through its regular extraction and verification process while using the Chromium package provided by nixpkgs instead.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/586838
base-commit: f08165cc7ec25ad452e67b109de747a606e9bfca
