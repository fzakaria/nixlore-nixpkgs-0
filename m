From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.0.224 -> 1.1.3
Date: Sun, 04 Jan 2026 23:27:32 +0000
Message-ID: <476964.rc2660004568@nixpkgs.nixlore.dev>
In-Reply-To: <476964.patch.0770c47dab4b@nixpkgs.nixlore.dev>
References: <476964@nixpkgs.nixlore.dev> <476964.patch.0770c47dab4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476964#discussion_r2660004568
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -197,6 +200,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>            $out/lib/opencode/node_modules/@opentui/$pkgName
>        fi
>      done
> +
> +    ${lib.optionalString (stdenvNoCC.hostPlatform.system != "x86_64-darwin") ''

Usually, we use `stdenv.buildPlatform.canExecute`: https://github.com/NixOS/nixpkgs/blob/9b172b6e3b1aaf92c7c3bd0bfc8b2899d00a821a/pkgs/by-name/hy/hyprland-workspaces-tui/package.nix#L31-L36

I'm not sure it would help here though.
