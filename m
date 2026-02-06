From: "nta" <nta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discord: quote client mods on darwin
Date: Fri, 06 Feb 2026 02:42:59 +0000
Message-ID: <487505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487505
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `desktopName` field can contain spaces (e.g. 'Discord PTB.app') and therefore the paths in postInstall should be quoted.

Fixes the following error:
```
error: Cannot build '/nix/store/x3l3kq8fyk29arz3z8mxxmdnlq3ax22f-discord-ptb-0.0.205.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qp3jljcfyl4bpf09i7d2xchv61mk9kq7-discord-ptb-0.0.205
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/srd3hq7jmsipi64kyr4fc1ij53s1b883-DiscordPTB.dmg
       > source root is .
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > mv: target 'PTB.app/Contents/Resources/_app.asar': No such file or directory
       For full logs, run:
         nix log /nix/store/x3l3kq8fyk29arz3z8mxxmdnlq3ax22f-discord-ptb-0.0.205.drv
```
To verify the change, I ran `NIXPKGS_ALLOW_UNFREE=1 nix build --impure --expr "(builtins.getFlake (toString ./.)).legacyPackages.aarch64-darwin.discord-ptb.override { withVencord = true; }"` and verified Vencord being present when running `open ./result/Applications/Discord\ PTB.app/`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/487505
base-commit: ecfe7c0e570a067b3b14906f0139d38e60f5c55a
