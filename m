From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/pipewire: add option to restart when config changes
Date: Thu, 06 Aug 2026 00:17:57 +0000
Message-ID: <549706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549706
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously after changing some pipewire configuration and switching to the new system config, the new pipewire config didn't get loaded and the user had to manually restart the service (after figuring out that their config was not applied by the module automatically).

  Reproduce the problem
1. query some pipewire config, e.g. `pw-cli info 0 | grep default.clock.rate` -> 48000
  2. override the previous config with this module and switch-to-configuration:

  ```nix
  {
    services.pipewire.extraConfig.pipewire."10-clock-rate" = {
      "context.properties" = {
        "default.clock.rate" = 44100;
      };
    };
  }
  ```
  3. observe that the same query still returns the old value: `pw-cli info 0 | grep default.clock.rate` -> 48000
  4. `systemctl --user restart pipewire.service`
  3. now it gives the new value: `pw-cli info 0 | grep default.clock.rate` -> 44100

I've seen socket activation + proper config reload needing `stopIfChanged = false`, but I'm not exactly sure why yet. Sometimes the new config applies without it, sometimes it doesn't.
The core behaviour matches the [docs](https://nixos.org/manual/nixos/unstable/#sec-unit-handling), where with `stopIfChanged = false`, `switch-to-configuration` says that the `pipewire.service` and `pipewire.socket` is being restarted, with `stopIfChanged = true` it says that these 2 are being stopped and `pipewire.socket` is being started, except the service logs don't mention any events for the latter.
Related issue which I only glanced at before sleep: https://github.com/NixOS/nixpkgs/issues/74899

I can imagine that config (and package?) changes were intentionally not restarting the services to avoid breaking apps (e.g. by manually restarting pipewire and pipewire-pulse while a video was playing in a browser, I had to reload the page to get audio working again), I wonder if we'd get mass reports that music/videos stopped playing after a system update's switch-to-configuration, and in worse cases a full app restart is needed.
If this was the intention, I recommend we document it instead in the options' descriptions, and put the reload functionality behind a new option.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549706
base-commit: e189cf1e3d05026646496be23f9be5a6014a74e3
