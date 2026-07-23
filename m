From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Thu, 23 Jul 2026 07:00:59 +0000
Message-ID: <529088.rc3636159777@nixpkgs.nixlore.dev>
In-Reply-To: <529088.patch.b98f9d835278@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev> <529088.patch.b98f9d835278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#discussion_r3636159777
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -32,6 +32,14 @@
> [...]
>  - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
>  
> +- The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
> +  Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
> +
> +  If you were relying on `NIX_XDG_DESKTOP_PORTAL_DIR`, migrate by either:
> +  - Configuring portals declaratively via `xdg.portal.config` or
> +    `xdg.portal.configPackages`.

This variable is not relevant to configs, only to portal definitions. Configs are in parent directory and we load them through xdg config dirs.

https://github.com/flatpak/xdg-desktop-portal/blob/1.20.0/src/xdp-portal-impl.c#L434
