From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: 3.79.0 -> 3.81.0
Date: Mon, 20 Apr 2026 11:12:51 +0000
Message-ID: <511409.rc3110194144@nixpkgs.nixlore.dev>
In-Reply-To: <511409.rc3110131898@nixpkgs.nixlore.dev>
References: <511409@nixpkgs.nixlore.dev> <511409.rc3110131898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511409#discussion_r3110194144
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
> @@ -2,34 +2,40 @@
> [...]
> -    xmljson
> +    syrupy
>    ];
> 
> +  # nixpkgs is only at uv_build 0.10.0
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'uv_build>=0.10.11,<0.11.0' 'uv_build>=0.10.0,<0.11.0'

Done.
