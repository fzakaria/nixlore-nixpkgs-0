From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 10 Feb 2026 17:26:08 +0000
Message-ID: <487711.rc2789291157@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2775481376@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2775481376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2789291157
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh
> @@ -0,0 +1,63 @@
> [...]
> +  # Create the output dir, and wrap the asar
> +  mkdir -p "${!outputBin}/bin"
> +  makeWrapper "@ELECTRON_PACKAGE@/bin/electron" "${!outputBin}/bin/${cmdProgram}" \
> +    --add-flags "$asarToWrap"                  \
> +    --inherit-argv0                            \
> +    --set-default ELECTRON_IS_DEV 0            \
> +    --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
> +    --add-flags "\${NIXOS_OZONE_WL:+\${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true --wayland-text-input-version=3}}"

I was checking out Arch Wiki about these flags (they recommend yet another different one) and found out that [their electron wrapper](https://gitlab.archlinux.org/archlinux/packaging/packages/electron39/-/blob/7e5266bf10e6e78325aa8fe128dad310b6e56443/electron-launcher.sh) reads the default flags from the `$XDG_CONFIG_HOME/electronXX-flags.conf` file. This seems like nice solution now that they are centralized in a single hook and not per application. Perhaps we could implement something similar?
