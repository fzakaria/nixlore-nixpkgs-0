From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sat, 21 Mar 2026 20:26:25 +0000
Message-ID: <501400.rc2970169376@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970169376
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/common.nix b/pkgs/development/libraries/webkit/common.nix
> @@ -76,17 +76,32 @@
> [...]
>    testers,
>    fetchpatch,
> +  libwpe,
> +  useGtkPort,
> +  meta,
> +  abiVersion ? "6.0",
> +  libjpeg,
> +  ...

A string `port` reads more naturally than a boolean here, and leaves room if more ports ever show up. This also lets you add an `assert` for early validation. A couple of related things worth addressing while touching this area:
- `gi-docgen` and `gobject-introspection` are GTK-specific and should be gated on the port in `nativeBuildInputs`
- `extraBuildInputs` / `extraNativeBuildInputs` / `extraCmakeFlags` escape hatches are handy for port-specific overrides without touching `common.nix` (same pattern as glibc / wlroots)

Suggested shape for this part of the interface:
```nix
  gi-docgen ? null,
  gobject-introspection ? null,
  gtk4 ? null,
  abiVersion ? "6.0",

  libjpeg ? null,
  libwpe ? null,

  port,

  enableExperimental ? false,
  enableGeoLocation ? true,
  systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
  withLibsecret ? true,

  extraBuildInputs ? [ ],
  extraNativeBuildInputs ? [ ],
  extraCmakeFlags ? [ ],

  meta,
}:

assert lib.assertOneOf "port" port [ "gtk" "wpe" ];

let
  gtkPort = port == "gtk";
  wpePort = port == "wpe";
  finalName = if gtkPort then "webkitgtk" else "wpewebkit";
```
