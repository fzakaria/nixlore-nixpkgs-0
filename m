From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go_1_{26,27}: clean up preInstall phase
Date: Sun, 27 Sep 2026 22:08:45 +0000
Message-ID: <567671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567671
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on top of #565635, just the last commit is new. Bit of a doozy to explain, but stick with me here!

To understand how the patch got here, start by looking at the old code. The intent of the first condition was to determine whether Go was cross-compiling, so we can move things around accordingly. (See the comment I left in the new code for more specific details.) Therefore, I changed this check into the more explicit `isCrossGo`. It excludes `GOARM` because that doesn't affect the name of the folder, and therefore there's no need to do anything when the only variance is in the ARM version. I tested and this works in what I imagine must be the impossibly rare case of cross-compiling from ARMv8 to ARMv7.

Now for the internal `optionalString` condition in both branches. This check simplifies into `GOHOSTARCH != GOARCH || GOOS != GOHOSTOS`, which is identical to `isCrossGo`; therefore, inline it as true in the first case, and as false in the second case (because if it were true the first branch would have been taken).

The second conditional represents the case of build == host && host != target, with the idea being to remove useless tools for the target so that only tools for the host are left. This was only necessary due to some previous messy behavior, which is now being corrected in #565635. (The old code was misusing the `targetPlatform` as where we were compiling the compiler to; things only worked because a compiler for the `buildPlatform` happened to be compiled too, which was then taken for it's embedded compilers. Pretty cursed.) Therefore, remove this branch completely; `targetPlatform` doesn't even really make sense as a concept for Go because it's a native cross-compiler, and we can provide those compilers at runtime.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567671
base-commit: 1c72156bcb59eb55250f3db6ff2099543bb1fd7e
