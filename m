From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Mon, 06 Oct 2025 16:47:50 +0000
Message-ID: <447898.rc2407411698@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2407411698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0/default.nix b/pkgs/development/interpreters/guile/3.0/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  postInstall = ''
> +    sed -i "$out/lib/pkgconfig/guile"-*.pc    \
> +        -e "s|-lunistring|-L${libunistring}/lib -lunistring|g ;
> +            s|-lltdl|-L${libtool.lib}/lib -lltdl|g ;
> +            s|-lcrypt|-L${libxcrypt}/lib -lcrypt|g ;
> +            s|^Cflags:\(.*\)$|Cflags: -I${libunistring.dev}/include \1|g ;
> +            s|includedir=$out|includedir=$dev|g
> +            "

I think we should use substituteInPlace here
