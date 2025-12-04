From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add versionConfigScript to disable auto update
Date: Thu, 04 Dec 2025 06:31:26 +0000
Message-ID: <467729.rc2587749326@nixpkgs.nixlore.dev>
In-Reply-To: <467729.rc2587664041@nixpkgs.nixlore.dev>
References: <467729@nixpkgs.nixlore.dev> <467729.rc2587664041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467729#discussion_r2587749326
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -121,41 +123,96 @@ else
> [...]
> +            ]
> +          }" \
> +          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
> +          --add-flags ${lib.escapeShellArg commandLineArgs} \
> +          "''${gappsWrapperArgs[@]}" ${lib.optionalString disableAutoUpdate ''
> +            \
> +            --set INTERNAL_VERSION "$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' $out/opt/QQ/resources/app/package.json)" \
> +            --run '${versionConfigScript} || exit'

maybe we should exit normally when INTERNAL_VERSION is not retrieved with no side effect
