From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 11:16:44 +0000
Message-ID: <497465.rc3009140546@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3009140546
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +    find $out/libexec/t3code -xtype l -delete
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/${finalAttrs.meta.mainProgram} \
> +      --add-flags "$out/libexec/t3code/apps/server/dist/index.mjs"
> +
> +    makeWrapper ${lib.getExe electron_40} $out/bin/t3code-desktop \
> +      --add-flags "$out/libexec/t3code/apps/desktop/dist-electron/main.js" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \

Sorry for my previous suggestion, but this line is unneeded with latest electron (second --add-flags line)
