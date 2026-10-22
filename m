From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolprop: init at 8.1.0
Date: Thu, 22 Oct 2026 12:46:29 +0000
Message-ID: <563143.rc4348469736@nixpkgs.nixlore.dev>
In-Reply-To: <563143.rc4169233818@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev> <563143.rc4169233818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143#discussion_r4348469736
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022124629.-hNVd9hDV6W4hHkWnsfrN0S0T036McBI5OY2TXFOwoQ@z>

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

The attributes are overridable, so the user could override e.g. if shared libraries are built.
So this makes it robust and checks for existence.
