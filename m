From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 20:29:57 +0000
Message-ID: <487711.rc2775899639@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2775481376@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2775481376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2775899639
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

Also I'm not at my computer to test it, but can we unconditionally pass the wayland flags? Which is to say: if a user has `XDG_SESSION_TYPE=x11` will Electron ignore the Wayland-related flags?
