From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add versionConfigScript to disable auto update
Date: Thu, 04 Dec 2025 06:12:43 +0000
Message-ID: <467729.rc2587711769@nixpkgs.nixlore.dev>
In-Reply-To: <467729.rc2587664041@nixpkgs.nixlore.dev>
References: <467729@nixpkgs.nixlore.dev> <467729.rc2587664041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467729#discussion_r2587711769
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

This is to prevent script failure, such as cases where INTERNAL_VERSION is not retrieved or the config.json unreadable. It usually won't happen.

The script is designed to always match the version config with the version of the installed QQ. If a mismatch occurs, like baseVersion doesn't match the installed QQ version or the buildId is wrong or baseVersion is not equal to curVersion, for the first two, QQ will forcibly create a new config.json (i.e. the autoupdate is enabled), for the last one, if the baseVersion is equal to the qq version, the script will fix the curVersion (i.e. the autoupdate is successfully disabled), otherwise, it will also cause qq forcibly creating a new config.json. In other cases, the config file will not be updated by QQ.
