From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: expose JSON Schema describing configuration format
Date: Sat, 17 Oct 2026 00:19:53 +0000
Message-ID: <565211.rc4300452897@nixpkgs.nixlore.dev>
In-Reply-To: <565211.patch.9d2f8439e23d@nixpkgs.nixlore.dev>
References: <565211@nixpkgs.nixlore.dev> <565211.patch.9d2f8439e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565211#discussion_r4300452897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -145,6 +145,9 @@ stdenv.mkDerivation (finalAttrs: {
>        --exec gzip -9 -n -c {} > {}.gz \;\
>        --exec brotli --best -f {} -o {}.br
>  
> +    mkdir -p $out/share
> +    cp $src/config/config-schema.json $out/share/config-schema.json

Please use a relative path to not ignore changes done by the build process or similar.
