From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolprop: init at 8.1.0
Date: Thu, 10 Dec 2026 10:27:50 +0000
Message-ID: <563143.rc4870846039@nixpkgs.nixlore.dev>
In-Reply-To: <563143.rc4169242598@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev> <563143.rc4169242598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143#discussion_r4870846039
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

postInstall was fixing the non-standard cmake behavior of coolprop 8.0.0, but 8.1.0 now behaves properly, so the whole postInstall section could go.
