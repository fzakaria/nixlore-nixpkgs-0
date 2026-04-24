From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Fri, 24 Apr 2026 14:25:44 +0000
Message-ID: <498572.rc3138338007@nixpkgs.nixlore.dev>
In-Reply-To: <498572.rc3137811823@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev> <498572.rc3137811823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#discussion_r3138338007
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -153,16 +155,18 @@ stdenv.mkDerivation {
> [...]
>      in
>      ''
>        mkdir -p "$out/bin"
>  
> -      makeWrapper "${browserBinary}" "$out/bin/chromium" \
> +      makeWrapper "${browserBinary}" "$out/bin/${browserName}" \
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +        --add-flags "--user-data-dir=\''${CHROME_USER_DATA_DIR:-\''${CHROME_CONFIG_HOME:-\''${XDG_CONFIG_HOME:-\''${HOME}/.config}}/${defaultDataDir}}" \

This is already done by upstream in https://github.com/imputnet/helium-linux/blob/e74f4a505a1f168086942a264d1c371731500ab2/patches/helium/linux/change-chromium-branding.patch#L73. Maybe we should use helium-linux repo instead of the regular helium one to also include linux specific patches
