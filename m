From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 19:40:53 +0000
Message-ID: <487711.rc2775724978@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2775481376@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2775481376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2775724978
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

Could just remove the wrapping `NIXOS_OZONE_WL` and only make it conditional upon `WAYLAND_DISPLAY`

I am aware of Electron ignoring `--ozone-platform-hint=auto` for 38+. Didn't know if I should keep it around for the couple Electron 37 packages still hanging around.
