From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolprop: init at 8.1.0
Date: Thu, 22 Oct 2026 12:47:18 +0000
Message-ID: <563143.rc4348477251@nixpkgs.nixlore.dev>
In-Reply-To: <563143.rc4169242598@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev> <563143.rc4169242598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143#discussion_r4348477251
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022124718.QFENy0CnbH07fsYqgZKQsr5aopKd-qEx6DQnNdPbMU4@z>

> diff --git a/pkgs/by-name/co/coolprop/package.nix b/pkgs/by-name/co/coolprop/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    "-DCPM_fmt_SOURCE=${fmt.dev}"
> +    "-DCPM_boost_headers_SOURCE=${boost.dev}/include"
> +    "-DCPM_IF97_SOURCE=${if97_src}"
> +    "-DCPM_REFPROP_headers_SOURCE=${refprop_headers_src}"
> +    "-DCPM_multicomplex_SOURCE=${multicomplex_src}"
> +  ];
> +
> +  postInstall = ''

the postInstall also creates a package config file, commonly used by projects to find libraries.
The CoolProp built doesn't do that by itself.
