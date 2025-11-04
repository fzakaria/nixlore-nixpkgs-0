From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanotts: fix build with cmake4, unbreak
Date: Tue, 04 Nov 2025 18:16:07 +0000
Message-ID: <455595.rc2491624408@nixpkgs.nixlore.dev>
In-Reply-To: <455595.patch.99fccc2055cf@nixpkgs.nixlore.dev>
References: <455595@nixpkgs.nixlore.dev> <455595.patch.99fccc2055cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455595#discussion_r2491624408
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanotts/package.nix b/pkgs/by-name/na/nanotts/package.nix
> @@ -35,6 +35,10 @@ stdenv.mkDerivation {
>    ];
>  
>    patchPhase = ''
> +    # fix 64-bit compilation error in picoapi.c: picoos_uint32 vs picoos_objsize_t
> +    substituteInPlace svoxpico/picoapi.c \
> +      --replace 'picoos_uint32 rest_mem_size;' 'picoos_objsize_t rest_mem_size;'

please use `--replace-fail` instead, as this will fail when upstream changes
