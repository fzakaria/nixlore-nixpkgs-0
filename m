From: "Walavouchey" <Walavouchey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kando: fix desktop item name
Date: Wed, 14 Oct 2026 18:12:33 +0000
Message-ID: <574087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574087
X-GitHub-Login: Walavouchey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, kando emits this error on kde wayland:
relevant error log
```
Failed to register with xdg-desktop-portal registry: r [DBusError]: Could not register app ID: App info not found for 'menu.kando.Kando'
    at e.flags.h._methodReturnHandlers.<computed> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:368477)
    at t (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:366119)
    at EventEmitter.<anonymous> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:366758)
    at EventEmitter.emit (node:events:514:28)
    at /nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:376681
    at Socket.<anonymous> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:394185)
    at Socket.emit (node:events:514:28)
    at emitReadable_ (node:internal/streams/readable:845:12)
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  type: 'org.freedesktop.portal.Error.Failed',
  text: "Could not register app ID: App info not found for 'menu.kando.Kando'",
  reply: d {
    type: 3,
    _sent: false,
    _serial: 914,
    path: undefined,
    interface: undefined,
    member: undefined,
    errorName: 'org.freedesktop.portal.Error.Failed',
    replySerial: 5,
    destination: ':1.123',
    sender: ':1.38',
    signature: 's',
    body: [
      "Could not register app ID: App info not found for 'menu.kando.Kando'"
    ],
    flags: 1
  }
}
Failed to connect to global shortcuts portal: r [DBusError]: An app id is required
    at e.flags.h._methodReturnHandlers.<computed> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:368477)
    at t (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:366119)
    at EventEmitter.<anonymous> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:366758)
    at EventEmitter.emit (node:events:514:28)
    at /nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:376681
    at Socket.<anonymous> (/nix/store/cm8r9qrzzrdn8qd6h94nc35rys406vxk-kando-3.0.0/share/kando/resources/app/.webpack/main/index.js:2:394185)
    at Socket.emit (node:events:514:28)
    at emitReadable_ (node:internal/streams/readable:845:12)
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21) {
  type: 'org.freedesktop.portal.Error.NotAllowed',
  text: 'An app id is required',
  reply: d {
    type: 3,
    _sent: false,
    _serial: 917,
    path: undefined,
    interface: undefined,
    member: undefined,
    errorName: 'org.freedesktop.portal.Error.NotAllowed',
    replySerial: 7,
    destination: ':1.123',
    sender: ':1.38',
    signature: 's',
    body: [ 'An app id is required' ],
    flags: 1
  }
}
Global shortcuts portal is not available. Shortcuts will not work on KDE Wayland. Please install xdg-desktop-portal-kde to enable this feature.
```
kando can't connect to the desktop portal using its app id "menu.kando.Kando" if the corresponding desktop item file name ("menu.kando.Kando.desktop") doesn't exist, but this package creates it as "kando.desktop". this pr fixes the name mismatch and the error message disappears

related papertrail regarding the issue: https://github.com/kando-menu/kando/pull/1416

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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

maintainer ping @tomasajt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574087
base-commit: f867a2f55fa193023b98791b921025416ab55392
