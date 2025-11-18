From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Tue, 18 Nov 2025 22:54:44 +0000
Message-ID: <463023.rc2539873989@nixpkgs.nixlore.dev>
In-Reply-To: <463023.patch.8151f333a612@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev> <463023.patch.8151f333a612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#discussion_r2539873989
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
> @@ -17,7 +17,8 @@ stdenvNoCC.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    (python3.withPackages (p: [ p.fontforge ]))
> +    python3
> +    python3.pkgs.fontforge

Use `python3Packages.fontforge` for something something splicing reason. (ref: https://github.com/NixOS/nixpkgs/issues/211340)
