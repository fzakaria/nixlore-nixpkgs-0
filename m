From: "bryab" <bryab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add blackmagic-fusion-studio package
Date: Fri, 23 Oct 2026 16:40:10 +0000
Message-ID: <577939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577939
X-GitHub-Login: bryab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new package for Blackmagic Fusion Studio, a professional compositing application used as part of a production pipeline for films, TV shows and commercials.  It can be compared to Foundry Nuke or Adobe After Effects.

Blackmagic Fusion Studio is a commercial product and requires a license dongle to operate.  The official page is here: https://www.blackmagicdesign.com/products/fusion.

Fusion is also bundled inside of Davinci Resolve, which is already provided as a package here, and this package is heavily based on that package.  This package is for the standalone version of Fusion, which uses a different workflow than the version within Davinci Resolve and runs a bit better on lower end systems.  Unlike Davinci Resolve, there is no modern free version of standalone Fusion.

For proper render farm support, a separate `blackmagic-fusion-studio-render-node` package would have to be created, to run the standalone headless version of Fusion for rendering.  This package currently works for most typical Fusion usage which is solely within the main GUI application.

I have in the past used Fusion in the context of a VFX studio as a pipeline technical director.  This package hasn't been tested for use in such an environment, where further customization may be necessary, such as which Python version is included for scripting purposes.  This package simply uses the latest version of `python3` available in nixpkgs, and it works.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577939
base-commit: 3ec636362e1816bc2f0888fa0fa2c69f1bc9e504
