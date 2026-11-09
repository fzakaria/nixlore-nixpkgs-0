From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutris_unwrapped: fix crash at launch
Date: Mon, 09 Nov 2026 06:35:18 +0000
Message-ID: <585282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585282
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes crash at launch:
```
Traceback (most recent call last):
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/bin/.lutris-wrapped", line 69, in <module>
    from lutris.gui.application import LutrisApplication
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/gui/application.py", line 41, in <module>
    from lutris.game import GAME_START, GAME_STOPPED, Game, export_game, import_game
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/game.py", line 17, in <module>
    from lutris.config import LutrisConfig
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/config.py", line 8, in <module>
    from lutris import settings, sysoptions
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/sysoptions.py", line 10, in <module>
    from lutris.util.display import DISPLAY_MANAGER, SCREEN_SAVER_INHIBITOR, is_compositing_enabled, is_display_x11
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/util/display.py", line 134, in <module>
    DISPLAY_MANAGER = get_display_manager()
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/util/display.py", line 128, in get_display_manager
    return DisplayManager(screen)
  File "/nix/store/p3r60dsvxqiaiyxjx4a3hs4zxi3fgrp3-lutris-unwrapped-0.5.22/lib/python3.14/site-packages/lutris/util/display.py", line 60, in __init__
    self.rr_screen = GnomeDesktop.RRScreen.new(screen)
                     ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m53s13gvvx7nj0crv3faa22mhb2sr5s3-python3.14-pygobject-3.58.0/lib/python3.14/site-packages/gi/module.py", line 123, in __getattr__
    raise AttributeError(f"{self.__name__!r} object has no attribute {name!r}")
AttributeError: 'gi.repository.GnomeDesktop' object has no attribute 'RRScreen'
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585282
base-commit: 6c93789e7edbd7cdabfae091642f4f8383299f87
