From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: 1.0.3 -> 1.0.4
Date: Fri, 10 Jul 2026 14:59:52 +0000
Message-ID: <525664.rc3559884622@nixpkgs.nixlore.dev>
In-Reply-To: <525664.rc3528004127@nixpkgs.nixlore.dev>
References: <525664@nixpkgs.nixlore.dev> <525664.rc3528004127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525664#discussion_r3559884622
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
> @@ -3,44 +3,51 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-N5Ahetw/zOXDrEiR1umQNF6i3yeawavoLceiU+xD//g=";
>    };
>  
> -  nativeBuildInputs = [ which ];
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "-Werror" ""
> +  '';

I think `-Werror` should be generally disabled when packaging software, it's better suited for development/CI, but I don't have a strong opinion on that, reverted.
