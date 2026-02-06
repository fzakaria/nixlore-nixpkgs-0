From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 18:54:18 +0000
Message-ID: <487711.rc2775562249@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2775481376@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2775481376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2775562249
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

> No. [#461622 (comment)](https://github.com/NixOS/nixpkgs/issues/461622#issuecomment-3534295968)

I'm not sure what you mean by "it's different in every single app", `--ozone-platform-hint=auto` is ignored since electron 38 in favor of `XDG_SESSION_TYPE` and we don't support electron 37 because it's EOL.

> Also we don't want to break IME support

Perhaps the IME related flags are still necessary but then they should not be passed conditionally on `NIXOS_OZONE_WL` since systems without this env variable defined but with wayland display will start apps without them.
