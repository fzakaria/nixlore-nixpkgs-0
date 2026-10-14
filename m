From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chatgpt: avoid ad-hoc sign on darwin
Date: Wed, 14 Oct 2026 03:28:44 +0000
Message-ID: <573865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573865
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the app during `versionCheck` can attach a protected `com.apple.macl` xattr to `ChatGPT.app` on macOS, causing the error reported in #572863. The workaround in that PR also broke OpenAI's original code signature.

Inspired by #573413 (though it didn't identify the root cause), I found that `versionCheck` was triggering the issue by launching the app.

This PR fixes it by skipping `installCheck` and re-enabling `dontStrip` on darwin.
```
➜ codesign --verify --strict --verbose /nix/store/73m9ishzbsqdh6xvd3d2rqi982ac1389-chatgpt-26.1007.30912/Applications/ChatGPT.app
/nix/store/73m9ishzbsqdh6xvd3d2rqi982ac1389-chatgpt-26.1007.30912/Applications/ChatGPT.app: valid on disk
/nix/store/73m9ishzbsqdh6xvd3d2rqi982ac1389-chatgpt-26.1007.30912/Applications/ChatGPT.app: satisfies its Designated Requirement
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573865
base-commit: 218414d9075dc7d1bdf7f840e11869319b50e0df
