From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Wed, 24 Sep 2025 14:04:29 +0000
Message-ID: <428742.rc2375923232@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc2373662102@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc2373662102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2375923232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> +
> +    cp -r dist/*/resources $out/share/github-desktop
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/github-desktop \
> +      --add-flag $out/share/github-desktop/resources/app \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --prefix PATH : "${lib.makeBinPath finalAttrs.buildInputs}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \

But when we build from source, things should already be linked correctly or not?
