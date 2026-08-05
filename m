From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.28.1 -> 1.29.0
Date: Wed, 05 Aug 2026 20:35:00 +0000
Message-ID: <549660.r4868518344@nixpkgs.nixlore.dev>
In-Reply-To: <549660@nixpkgs.nixlore.dev>
References: <549660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549660#pullrequestreview-4868518344
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This version of ShogiHome depends on electron_42, which will be EOL before nixos-26.11. Since we will have to do this backport and further updates sooner or later, I am backporting this version to nixos-26.05 now.

https://endoflife.date/electron
```console
> tree /nix/store/a69zfhcc0w34r8rqwq59hplkmls8v345-shogihome-1.29.0/
/nix/store/a69zfhcc0w34r8rqwq59hplkmls8v345-shogihome-1.29.0/
├── bin
│   └── shogihome
└── share
    ├── applications
    │   └── shogihome.desktop
    ├── icons
    │   └── hicolor
    │       └── scalable
    │           └── apps
    │               └── shogihome.svg
    └── lib
        └── shogihome
            ├── locales
            │   ├── en-US.pak
            │   └── ja.pak
            ├── resources
            │   ├── app.asar
            │   └── default_app.asar
            └── resources.pak

12 directories, 8 files

> /nix/store/a69zfhcc0w34r8rqwq59hplkmls8v345-shogihome-1.29.0/bin/shogihome
[2026-08-06T05:30:03.604] [INFO] app - start main process: linux /nix/store/glxscadl6l03wa3hy4nb98rq9q5gbzhi-electron-unwrapped-42.7.1/libexec/electron/electron 178770
[2026-08-06T05:30:03.605] [INFO] app - app: electron-shogi 1.29.0
[2026-08-06T05:30:03.606] [INFO] app - process argv: /nix/store/glxscadl6l03wa3hy4nb98rq9q5gbzhi-electron-unwrapped-42.7.1/libexec/electron/electron /nix/store/a69zfhcc0w34r8rqwq59hplkmls8v345-shogihome-1.29.0/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2026-08-06T05:30:03.830] [INFO] app - on will-finish-launching
[2026-08-06T05:30:03.837] [INFO] app - create BrowserWindow
[2026-08-06T05:30:03.927] [INFO] app - load app URL
[2026-08-06T05:30:04.407] [INFO] app - start renderer process: APP_VERSION=1.29.0
[2026-08-06T05:30:04.458] [INFO] app - set language: ja
[2026-08-06T05:30:04.476] [INFO] app - mount app
(node:178770) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(Use `electron --trace-deprecation ...` to show where the warning was created)
```
https://github.com/user-attachments/assets/9f52ce6e-1494-41d9-ae05-67f96c94486f

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549660`
Commit: `39c2c84f2ececcc07385bd2062dec15d76c1eacb`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin` - `sandbox=false`

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
