From: "thesleepyraven" <thesleepyraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mycustomapplication
Date: Thu, 16 Jul 2026 12:06:43 +0000
Message-ID: <542550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542550
X-GitHub-Login: thesleepyraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build any flutter application that depends on sqlite3 v3.4.0 from pub.dev

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/nix/store/73a07lcw6g7xa917z74cilb8h8jl765v-sqlite3_flutter_libs-0.6.0+eol.drv
  /nix/store/cpbybkgzwlfzp2pvahddig9253svby6w-sqlcipher_flutter_libs-0.7.0+eol.drv
  /nix/store/d6dlkczz8lllwpgbw4c8n0ph67kvrv3g-sqlite3-3.4.0.drv
  /nix/store/zhg5hlzr4fw5c8fhcfaz4kmip1828q80-onlypages-0.0.1-package-config.json.drv
  /nix/store/hsxy4hmpvyqprj3v9fsd4mk9p9ijzc64-onlypages-0.0.1-package-config-with-root.json.drv
  /nix/store/d21d0p8w70s1pjgx791frkw1xnpjdmzb-onlypages-0.0.1.drv
building '/nix/store/cpbybkgzwlfzp2pvahddig9253svby6w-sqlcipher_flutter_libs-0.7.0+eol.drv'...
building '/nix/store/d6dlkczz8lllwpgbw4c8n0ph67kvrv3g-sqlite3-3.4.0.drv'...
building '/nix/store/73a07lcw6g7xa917z74cilb8h8jl765v-sqlite3_flutter_libs-0.6.0+eol.drv'...
error: Cannot build '/nix/store/d6dlkczz8lllwpgbw4c8n0ph67kvrv3g-sqlite3-3.4.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gz0rkibqbbph2376kw0984xrwm69gcz2-sqlite3-3.4.0
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/07qm51awa6ywc7gwcms8k5mx3n3whxs1-pub-sqlite3-3.4.0
       > source root is pub-sqlite3-3.4.0
       > Running phase: patchPhase
       > substitute(): ERROR: file 'lib/src/hook/description.dart' does not exist
       For full logs, run:
         nix log /nix/store/d6dlkczz8lllwpgbw4c8n0ph67kvrv3g-sqlite3-3.4.0.drv
error: Cannot build '/nix/store/d21d0p8w70s1pjgx791frkw1xnpjdmzb-onlypages-0.0.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2z3vkldfy31fz1qqra007h0avz26ydgc-onlypages-0.0.1-pubcache
         /nix/store/b87yq7hxc8b2yn7g4l235w5gyrvlf5gn-onlypages-0.0.1-debug
         /nix/store/id4byz77q3hk5n5navhvd1xklkianb15-onlypages-0.0.1
```

### Additional context

onlypages is my flutter app that I am working on(did not put it on github yet but will do it if more context is needed) since a couple of days ago.
I am trying to build the project using nix build from the project directory but nix is producing above error.
I am using buildFlutterApplication to build the app in my flake.nix file.
The project depends on drift and drift_flutter which pull sqlite3 transitively from pub.dev.
The patch being applied by the dart sqlite3 postPatch job in [dart sqlite3 patch](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix) is looking for a file that changed its location in the 3.4.0 update of sqlite3 package in pub.dev.
The new location is now lib/src/hook/compile/description.dart since v3.4.0 of the sqlite3 library.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre1034379.18b9261cb329`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/zkcdrh6rd96m829ai5sh32f12fsc7g9s-nixos/nixos`

### Notify maintainers

@RossComputerGuy @FlafyDev @hacker1024 @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542550
