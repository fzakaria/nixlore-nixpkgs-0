From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] websurfx: cleanup, websurfx: 1.24.47 -> 1.24.48
Date: Tue, 24 Feb 2026 05:24:37 +0000
Message-ID: <492663.rc2844584711@nixpkgs.nixlore.dev>
In-Reply-To: <492663.rc2835946340@nixpkgs.nixlore.dev>
References: <492663@nixpkgs.nixlore.dev> <492663.rc2835946340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492663#discussion_r2844584711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
> @@ -38,11 +32,12 @@ rustPlatform.buildRustPackage {
> [...]
> -
> -    cp -r websurfx $out/etc/xdg/
> -    cp -r public $out/opt/websurfx/
> +    cp -r websurfx $out/etc/xdg
> +    cp -r public $out/opt/websurfx
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

Yes, but it's not continent to run the update script manually with `nix-shell maintainers/scripts/update.nix --argstr package <package-name>`.
