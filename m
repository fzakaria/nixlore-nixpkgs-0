From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] github-copilot-cli: improve dependency handling + add maintainer
Date: Thu, 21 May 2026 09:46:56 +0000
Message-ID: <522599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522599
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-   **github-copilot-cli: improve dependency handling**

    Add glib and libsecret as dependencies for builds that might need them.
    Replace `autoPatchelfIgnoreMissingDeps = true` with an explicit list of
    the dependencies we're deliberately ignoring.

    GitHub Copilot CLI isn't an open source tool and the documentation isn't
    clear on what each possible dependency is used for.  I expect some
    dependencies are only used in rare scenarios or would never be used by
    the CLI tool and are just inhereted from some of the desktop Copilot
    applications.  That means there's a bit of a guessing game in balancing
    (a) the desire to provide all the tools Copilot might use and (b) not
    growing the package closure for no real benefit.

    I've added glib and libsecret as I don't think they significantly expand
    the closure and are relatively likely to be useful.  I've left out the
    tools that seem most useful for GUI and media interfaces as they're
    bulky and seem likely to be included because they're common with
    GUI-based Copilot tools rather than because they're needed for GitHub
    Copilot CLI.

-   **github-copilot-cli: add me-and as maintainer**

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522599
base-commit: de83b8f3708b8375dab3e9da541b40a93e1a644d
