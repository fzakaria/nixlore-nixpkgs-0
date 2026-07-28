From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Tue, 28 Jul 2026 23:32:53 +0000
Message-ID: <545592.rc3669897849@nixpkgs.nixlore.dev>
In-Reply-To: <545592.patch.eb0ce37186bb@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev> <545592.patch.eb0ce37186bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592#discussion_r3669897849
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -33,19 +36,20 @@ symlinkJoin {
> [...]
> +        }
> +
> +      ${lib.optionalString withConfigtool ''
> +        # Configtool call libexec/fcitx5-qt5-gui-wrapper for gui addons in FCITX_ADDON_DIRS
> +        wrapProgram $out/bin/fcitx5-config-qt --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5"
> +      ''}
>  
>      pushd $out

The following texts are 2 space indentation. But your changes are 4. Please alignment.
