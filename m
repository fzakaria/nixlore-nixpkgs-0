From: "dfdgsdfg" <dfdgsdfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] kime: 3.1.1 -> 3.2.0
Date: Sun, 01 Nov 2026 06:31:59 +0000
Message-ID: <577828.rc4434650003@nixpkgs.nixlore.dev>
In-Reply-To: <577828.rc4431492919@nixpkgs.nixlore.dev>
References: <577828@nixpkgs.nixlore.dev> <577828.rc4431492919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577828#discussion_r4434650003
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
> @@ -104,24 +132,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ++ lib.optionals withGtk3 [ gtk3 ]
> -    ++ lib.optionals withGtk4 [ gtk4 ]
> -    ++ lib.optionals withQt5 [ qt5.qtbase ]
> -    ++ lib.optionals withQt6 [ qt6.qtbase ];
> +  buildInputs = [
> +    libxkbcommon
> +    wayland
> +  ]

I checked this with local overrides at e4a4f248edaa585e9dfeb2e592fd4cca74c8d9d8 on x86_64-linux, with the Nix sandbox enabled and the existing Cargo checks retained. All three cases set `withWayland = false`:

| Configuration | Result |
| --- | --- |
| Otherwise unmodified PR | Build, all 84 Cargo tests, and install check pass |
| Remove direct `libxkbcommon` and `wayland` entries from `buildInputs`; retain the default GTK/Qt modules | Build, all 84 Cargo tests, and install check pass |
| Same removal, also setting `withGtk3`, `withGtk4`, `withQt5`, and `withQt6` to `false` | `buildPhase` passes; `checkPhase` fails linking the `kime-wayland` binary-test and library-test targets |

The last case fails with:

```text
cannot find -lxkbcommon: No such file or directory
```

The default configuration masks the missing direct dependency because Qt5 propagates `libxkbcommon`; GTK also propagates `wayland`. Although Meson skips the Wayland frontend, the current `cargo test --release --frozen` still includes `kime-wayland` in its workspace-wide checks.

So `libxkbcommon` is needed for the current checks even with `withWayland = false`. Making both build inputs conditional would also need to retain `libxkbcommon` for checks or make test package selection follow the enabled frontends. This result does not establish an unconditional build-time requirement for `wayland` itself.

The candidate-window runtime wrapper was retained in all three cases: its eframe Wayland/X11 support is independent of the `kime-wayland` frontend option.
