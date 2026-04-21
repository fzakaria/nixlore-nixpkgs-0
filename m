From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-duo: fix build
Date: Tue, 21 Apr 2026 07:01:55 +0000
Message-ID: <512001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512001
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails to build on Linux and is marked as broken on Darwin; now builds on both.

Current failing build log
```console
$ nix build github:NixOS/nixpkgs#gitlab-duo
error: Cannot build '/nix/store/7gz2i8v3fvki5im94pm8aq816bhhkkqp-gitlab-duo-8.67.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0
       Last 25 log lines:
       >   [17ms] compile  ./bin/duo-linux-arm64
       > ===> Successfully built: ./bin/duo-linux-arm64
       > ===> All builds completed successfully!
       > Finished npmBuildHook
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0
       > shrinking /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0/bin/duo
       > checking for references to /nix/var/nix/builds/nix-1677-2890067205/ in /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0...
       > patching script interpreter paths in /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 8.67.0 in the output of the command /nix/store/hmai362411rb7xad3n5njsz3lapmryb8-gitlab-duo-8.67.0/bin/duo --version
       > 323003 |   }
       > 323004 |   enhanceDscWithOpenTelemetryRootSpanName(client);
       > 323005 |   setupEventContextTrace(client);
       > 323006 |   return client;
       > 323007 | }
       > 323008 | function validateOpenTelemetrySetup() {
       >          ^
       > SyntaxError: Cannot declare a function that shadows a let/const/class/function variable '_init'.
       >       at <parse> (/$bunfs/root/duo-linux-arm64:323008:1)
       >       at native:11:43
       >
       > Bun v1.3.11 (Linux arm64)
       For full logs, run:
         nix log /nix/store/7gz2i8v3fvki5im94pm8aq816bhhkkqp-gitlab-duo-8.67.0.drv
$
```
This looks like a bug in Bun's bundling; by building from the dist instead of source it Just Works™.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512001
base-commit: 0efb18df096b872abe98315e56905e1e4bd8f819
