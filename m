From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 17 Jan 2026 15:50:47 +0000
Message-ID: <480768.rc2701234929@nixpkgs.nixlore.dev>
In-Reply-To: <480768.patch.f48191c7be9d@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev> <480768.patch.f48191c7be9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#discussion_r2701234929
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -105,6 +113,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postFixup = ''
>      mkdir -p $python/lib
>      mv $out/lib/python* $python/lib/
> +
> +    ${lib.optionalString (keaAdminUtils != [ ]) ''
> +      wrapProgram $out/bin/kea-admin \
> +          --suffix PATH : ${lib.makeBinPath keaAdminUtils}
> +    ''}

I think we should build this wrapper conditionally based on choices made in the kea module.
