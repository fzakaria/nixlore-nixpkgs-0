From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 10:27:46 +0000
Message-ID: <531887.rc3412749206@nixpkgs.nixlore.dev>
In-Reply-To: <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.patch.e84561a8ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412749206
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
> @@ -87,8 +120,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart.service \
>        --replace-fail "__PATH__" "$out"
> +
> +    ln -s ${migrate_v016 { inherit (finalAttrs) src version; }}/bin/migrate_v016 $util/bin/migrate_v016
> +  '';
> +
> +  preCheck = ''
> +    export STORE=Sqlite

We might want to use `RocksDb` here to match upstream, and since it's kind of the "default" recommended store for non-distributed deployments.
