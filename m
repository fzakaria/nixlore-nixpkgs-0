From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Mon, 20 Jul 2026 20:30:18 +0000
Message-ID: <543940.rc3617347575@nixpkgs.nixlore.dev>
In-Reply-To: <543940.patch.f3854ab53621@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev> <543940.patch.f3854ab53621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#discussion_r3617347575
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    cp $src/desktop/icon.png $out/share/icons/hicolor/512x512/apps/gomuks-desktop.png
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/gomuks-desktop \
> +      --add-flags $out/share/gomuks-desktop/resources/app.asar \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --set-default GOMUKS_DESKTOP_BINARY_PATH $out/share/gomuks-desktop/resources/gomuks \

Would it be possible to just set `GOMUKS_DESKTOP_BINARY_PATH` to the non-copied version of the `gomuks` binary?
Then you could update the patch to just do an early `return` from `packageAfterCopy`
