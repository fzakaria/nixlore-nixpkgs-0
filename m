From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 03:34:22 +0000
Message-ID: <494511.rc2862327578@nixpkgs.nixlore.dev>
In-Reply-To: <494511.patch.b7e27aa8844c@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev> <494511.patch.b7e27aa8844c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#discussion_r2862327578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pyjwt
> +  ]
> +  ++ httpx.optional-dependencies.http2
> +  ++ pyjwt.optional-dependencies.crypto;
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'

```suggestion
      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
```
