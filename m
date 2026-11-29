From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] starsector: 0.98.5a-RC7 -> 0.98.5a-RC9
Date: Sun, 29 Nov 2026 22:44:46 +0000
Message-ID: <595264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595264
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps starsector to 0.98.5a-RC9. One file, two lines: the version and the source hash.

I bumped this by hand because the update script can't see the release. It scrapes the version string out of <https://fractalsoftworks.com/preorder/>, which answers 403 to curl, with and without a browser user agent. The download host is fine and serves RC9 normally.

The packaging is unchanged. All five substitutions in postPatch still matched and both paths the install phase drops are still present, so RC9 didn't move the launcher layout.

## Testing
```
$ nix build .#starsector
...
$ nixpkgs-review rev HEAD
1 package updated:
starsector (0.98.5a-RC7 -> 0.98.5a-RC9)
1 package built:
starsector
```
The launcher starts and finds the mods installed under the XDG data directory:
```
Starting Starsector 0.98.5a-RC9 launcher
Running in /nix/store/...-starsector-0.98.5a-RC9/share/starsector
OS: Linux 6.18.64
Java version: 17.0.21.1 (64-bit)
Max memory: 2048MB
Found mod: MagicLib [.../.local/share/starsector/mods/MagicLib-1.6.2]
Found mod: lunalib [.../.local/share/starsector/mods/LunaLib-2.1.0]
...
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595264
base-commit: 196da2b05cc76258c89fde68c8f4bc07cc5a894f
