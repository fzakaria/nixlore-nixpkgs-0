From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolprop: init at 8.1.0
Date: Fri, 02 Oct 2026 19:46:45 +0000
Message-ID: <563143.rc4169233818@nixpkgs.nixlore.dev>
In-Reply-To: <563143.patch.a340f6587b7b@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev> <563143.patch.a340f6587b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143#discussion_r4169233818
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261002194645.Ns1Oc8VO3Z5dVefHUZjcFjyNDrqKlKrJedViQMlxwhM@z>

> diff --git a/pkgs/by-name/co/coolprop/package.nix b/pkgs/by-name/co/coolprop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    "-DCPM_REFPROP_headers_SOURCE=${refprop_headers_src}"
> +    "-DCPM_multicomplex_SOURCE=${multicomplex_src}"
> +  ];
> +
> +  postInstall = ''
> +        mkdir -p $out/lib $out/include $out/lib/pkgconfig
> +
> +        if [ -d $out/shared_library ]; then

why are we checking if a directory exists here? the build should be deterministic right?
