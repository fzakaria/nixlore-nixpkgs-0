From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wechat: 4.1.13.26 -> 4.1.13.29; 4.1.15.55-270135 -> 4.2.1.5-270597 (Darwin)
Date: Tue, 17 Nov 2026 05:20:23 +0000
Message-ID: <589331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589331
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **wechat: fix update script and opt out of auto-update**
- **wechat: 4.1.13.26 -> 4.1.13.29; 4.1.15.55-270135 -> 4.2.1.5-270597 (darwin)**
- **wechat: fix WeChatAppEx desktop/Wayland handling and runtime deps**

1. Remove the `NIXOS_OZONE_WL` wrapper on `WeChatAppEx`, as `wechat` now passes `--ozone-platform=wayland` / `--ozone-platform=x11` natively based on `QGuiApplication::platformName()`.
2. Fix the `Exec` path in `com.tencent.wechatappex.desktop` to point to `$out/opt/wechat/RadiumWMPF/runtime/WeChatAppEx`.
3. Suffix `PATH` in `bin/wechat` with `dbus`, `glib`, `which`, and `xdg-utils` for file manager / portal / shortcut fallback commands (`dbus-send`, `gdbus`, `which`, `xdg-open`).
4. Add `libsecret` and `pciutils` to `runtimeDependencies` for `WeChatAppEx` `dlopen` (`libsecret-1.so.0`, `libpci.so.3`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589331
base-commit: fffeeef92db9efbe06d0b25928fbaf2b706e0913
