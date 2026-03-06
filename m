From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reqable: add wrapGAppsHook3 to fix GSettings runtime error
Date: Fri, 06 Mar 2026 02:45:05 +0000
Message-ID: <484793.rc2893504242@nixpkgs.nixlore.dev>
In-Reply-To: <484793.patch.477c1d80fc7a@nixpkgs.nixlore.dev>
References: <484793@nixpkgs.nixlore.dev> <484793.patch.477c1d80fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484793#discussion_r2893504242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
> @@ -72,11 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    preFixup = ''
> -    mkdir $out/bin
>      makeWrapper $out/share/reqable/reqable $out/bin/reqable \
> -      --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
> -      --set GIO_MODULE_DIR "${glib.out}/lib/gio/modules"
> +     --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
> +     ''${gappsWrapperArgs[@]}

```suggestion
      --prefix LD_LIBRARY_PATH : $out/share/reqable/lib \
      ''${gappsWrapperArgs[@]}
```
