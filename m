From: "cnsta" <cnsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] app2unit: 1.4.2 -> 1.4.4
Date: Sun, 02 Aug 2026 08:52:18 +0000
Message-ID: <548360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548360
X-GitHub-Login: cnsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release: https://github.com/Vladimir-csp/app2unit/releases/tag/v1.4.4

Fixes the build, which currently fails in `buildPhase` since scdoc was bumped to 1.11.5:
    `Error at 70:17: Cannot nest inline formatting (began with _ at 69:43)`

Also adding myself as a maintainer at @fxzzi's suggestion (see review comment).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

`nixpkgs-review rev HEAD`
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
app2unit (1.4.2 → 1.4.4)

--------- Report for 'x86_64-linux' ---------
1 package built:
app2unit

Functional testing
```console
$ head -3 result/bin/app2unit
#!/nix/store/jbiq23y1hv48nckmb15iixs7rfz421y0-dash-0.5.13.5/bin/dash

A2U__TERMINAL_HANDLER=/nix/store/d9fl4p387n0jdmbrm5a5hbvzrhm1fpcs-xdg-terminal-exec-0.14.2/bin/xdg-terminal-exec

$ result/bin/app2unit --test foot.desktop
Command and arguments:
  >systemd-run
  >--user
  >--scope
  >--same-dir
  >--property=After=graphical-session.target
  >--property=PartOf=graphical-session.target
  >--property=SourcePath=/run/current-system/sw/share/applications/./foot.desktop
  >--slice=app.slice
  >--unit=app-Hyprland-foot-66e938a4.scope
  >--description=Foot - Terminal
  >--quiet
  >--collect
  >--
  >foot
```
`man app2unit` renders correctly; `installManPage` picked up the generated page (`gzipping man pages under …/share/man/`) and all six symlinks are present.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548360
base-commit: 5f07b73c398f68e49543e488b513060b32af8b9a
