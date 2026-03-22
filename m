From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsteam_api: init at 1.65
Date: Sun, 22 Mar 2026 00:58:17 +0000
Message-ID: <502080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502080
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this package, the library can be reusable for some other packages:
- arma3-unix-launcher
- ddnet
- keeperrl (after #502113)
- quaver (after #497714)
- rimsort
- samira
- taterclient-ddnet

Notice that the URLs `https://partner.steamgames.com/downloads/steamworks_sdk{,_164}.zip` can (by "can", I mean it is literally random) return 302 instead of 200 without cookies, so it is a bit of a pain. The URL without the version number is especially unreliable, but the URL with the version number can get 200 by about 1/3 chance. I do not know how to handle this better. Even Wayback Machine is not a good solution: it may archive the 302 redirection instead of the actual zip, and this URL can only be requested for archiving once a day. ~~One possible solution is to use the **unofficial** [mirror](https://github.com/rlabrecque/SteamworksSDK) on GitHub, which seems to be trustworthy (the owner of the repo is the developer of Steamworks.NET). We may at least use it in the update script if not as the package source.~~ I made my own [mirror](https://github.com/UlyssesZh/steamworks-sdk).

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502080
base-commit: 3854e89b6689742be8376df5bd57b841e3ea4c96
