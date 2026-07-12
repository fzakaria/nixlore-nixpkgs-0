From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/nixos-render-docs: add prepend content via 'experimental-config'
Date: Sun, 12 Jul 2026 14:21:40 +0000
Message-ID: <541056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541056
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new mode is supposed to absorb content that is currently added via --infile and recursive {=include=} As we restructure the nixpkgs manual we are goint to add pages to this file As a result we end up with a config file that describes the sidebar structure and what files map to which entry This is needed for 'docs.nixos.org' navigation; which will consume this file along with the .md files and render it into the portal

Example:

We are going to add or move files around in the manual.
Any file added to the `nav.json` via `--experimental-config` will also get rendered in https://docs.nixos.org/nixpkgs
we choose to use `experimental` as prefix; indicating that we might need some more iterations as the portal evolves to find the optimal format. So users should not expect this be stable yet.

We can slowly move and curate content into the nav.json.
The benefit: migration can be performed piecemeal; anchors stay intact.
After migration is done we have a complete meta-file that describes how to render the sidebar of  https://docs.nixos.org/nixpkgs

The same will be done in the nixos-manual -> https://docs.nixos.org/nixos

This is a screenshot of what it could look like:

https://github.com/user-attachments/assets/85a3485b-b0cf-4bdf-8263-6964f3ffa56b

The new "getting-started" is registered via nav.json; therefore renders at the start of the manual and would also render in docs.nixos.org

Existing content can be moved into the nav.json piece by piece in small PRs.

When everything is migrated we can deprecate the whole "part / chapter / section / subsection"  and `{=includes=}`

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541056
base-commit: d3b4cd1d5948e6f16059bb73cbde989073766119
