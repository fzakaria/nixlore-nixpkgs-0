From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sat, 07 Feb 2026 20:03:32 +0000
Message-ID: <487711.rc2778010764@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2775481376@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2775481376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2778010764
X-GitHub-Login: RossSmyth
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

Reading the chromium source I do not see any references to `WaylandWindowDecorations` or `WebRTCPipeWriteCapturer` anymore. Unsure when these were dropped. 

It also looks to me like the ime & text input version 3 are the default now as well. So these flags may be able to be dropped.
