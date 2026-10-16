From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {firefox,thunderbird}: disable nixpkgs-update for wrapper
Date: Fri, 16 Oct 2026 03:16:34 +0000
Message-ID: <574687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574687
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to avoid failed version bump attempts like:
https://nixpkgs-update-logs.nixos.org/thunderbird/2026-10-15.log

Firefox wrapper change also fixes `nix edit` position for librewolf and floorp-bin.
```
for browser in thunderbird firefox floorp-bin librewolf; do
  echo -n ${browser}:; EDITOR=echo nix edit -f. $browser
  echo -n ${browser}-unwrapped:; EDITOR=echo nix edit -f. ${browser}-unwrapped
done
```
```
thunderbird:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
thunderbird-unwrapped:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
firefox:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix
firefox-unwrapped:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
floorp-bin:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix
floorp-bin-unwrapped:/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
librewolf:/Users/ihrachyshka/src/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix
librewolf-unwrapped:/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/li/librewolf-unwrapped/package.nix
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574687
base-commit: 0e53a1ef16ed113606d80b2d0461468f4138457a
