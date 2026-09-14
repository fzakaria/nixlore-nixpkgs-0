From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: 1.1.5 -> 1.1.6
Date: Mon, 14 Sep 2026 08:17:11 +0000
Message-ID: <562474.rc4003343375@nixpkgs.nixlore.dev>
In-Reply-To: <562474.patch.457de4552288@nixpkgs.nixlore.dev>
References: <562474@nixpkgs.nixlore.dev> <562474.patch.457de4552288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562474#discussion_r4003343375
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -37,6 +37,11 @@ buildGoModule (finalAttrs: {
>      })
>    ];
>  
> +  # broken test introduce in 1.1.6
> +  postPatch = ''
> +    rm login/completion_code_test.go
> +  '';

Why not using the usual skip-test strategy for Go packages?
