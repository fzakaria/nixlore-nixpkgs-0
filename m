From: "lvanasse" <lvanasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tracecompass: 11.2.0 -> 12.1.0, fix GSettings schema lookup
Date: Sun, 25 Oct 2026 17:07:36 +0000
Message-ID: <578901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578901
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing PR https://github.com/NixOS/nixpkgs/pull/577599, I noticed had an issue with the Tracecompass Import file chooser.

Where it can abort the program when GTK cannot find any GSettings schemas. And this PR rework the declaration by add

1. the `wrapGAppsHook3` to the nativebuildInputs so that we can gather the GSettings information instead of pointing to a fix directory.
2. Since we uses the `wrapGAppsHook3` we need to do this in the preFixup phase since it needs to gather the information before we do the fixupPhase so that the wrapper has the right information to starts with.

I've also updated the version to the latest one and update the smoke test by adding a little check on the gsetting schemas.

This import select was making the previous version crash, now it's fixed:
1. Right click a project and select "Import"
2. Select General --> File System --> Browse root directory
https://github.com/user-attachments/assets/43248bea-9b9d-4fa8-ab54-7c05c55e7305

Assisted-by: OpenAI Codex (GPT-6)

## Things done

* Use `wrapGAppsHook3` instead of specific directory
    * This has the advantage of using the schema paths for Nix dependencies instead of forcing a specific one.
* Update the smoke test with a check on the GSettings schemas
* Update the latest version of tracecompass

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578901
base-commit: 5c8a169889e14c1ded03608259ef991872fa7202
