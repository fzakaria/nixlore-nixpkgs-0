From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] NixOS/plasma6: Modularize various services, avoid "with" & mixed use of "lib." / "inherits"
Date: Mon, 22 Jun 2026 04:17:17 +0000
Message-ID: <534124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

modularize various services.

- breeze themes inclusion and setting,
- gtk handling and breeze theme setting,
- drkonqi,
- plasma-browser-integration,
- kwallet,
- rebuild-cache-service

add options under `services.desktopManager.plasma6`
```
themes {
  breeze.enable
  gtk.enable
  gtk.setBreeze
}
services {
  drkonqi.enable
  plasma-browser-integration.enable
  kwallet.enable
  kwallet.unlock-with-luks
  rebuild-cache-service
}
```
and `environment.plasma6`
```
excludeRequiredPackages
```
## TODO:
- [ ] address added "FIXME"s
  - [ ] warn the user effectively about the potential danger of `excludeRequiredPackages`
  - [ ] conditional security wrapper helpers
  - [ ] dconf setting inconsistently removing expected defaults such as `button-layout`
  - [ ] assert boot.initrd.systemd.enable for the `kwallet.unlock-with-luks` option
- [ ] further modularization
  - [ ] setting `systemsettings` menus viability as relevant
  ( `environment.etc "xdg/kdeglobals"` `[KDE Control Module Restrictions][$i]` )
    - [ ] users editor when users are immutable, this fail silently otherwise
    - [ ] there are many more examples of this, List to be updated.
  - [ ] baloo/milou
  - [ ] fuse / kio-fuse
  - [ ] timezone etc, polkit exceptions,  hide related settings when not relevant
- [x] enable a exclude option for "required" packages
( although removing these can break many features, a good amount of them can be safely removed with proper understanding )

user testing would be greatly appreciated as I'm aware my use case is quite limited in scope.
testing can be as simple as
```nix
disabledModules = [ "${modulesPath}/services/desktop-managers/plasma6.nix" ];
imports = [ "${inputs.fsnkty-nixpkgs}/nixos/modules/services/desktop-managers/plasma6.nix" ];
```
thought likely, if you are on nixos-unstable, it will fail to eval as the `union` package is not yet available there as of writing.
hand testing real use cases feels important so while this PR is a draft, or until unstable has the `union` package, the PR wont include it.

## official testing & contribution compliance
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] ~~x86_64-darwin~~
  - [ ] ~~aarch64-darwin~~
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  screen.png looks fine
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [-] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
1 failure, `nixosTests.simple-container`, log file doesn't exist, just a link to a deleted store file.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [-] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
( fails on a i686 linux eval test? otherwise fine.)
- [X] Follows the [automation/AI policy].
No LLM/AI written code included or referenced in any commit
No LLM/AI influenced testing or debugging.
LLM/AI assisted research limited to at most duckduckgo search automatic prompts used at most to link to relevant media. unsure if I did or did not follow anything from it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/534124
base-commit: 8d96f2900e9b02aaa572236caf9e676d227e8797
