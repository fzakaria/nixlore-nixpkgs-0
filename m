From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 03:34:08 +0000
Message-ID: <494511.rc2862327001@nixpkgs.nixlore.dev>
In-Reply-To: <494511.patch.7f64a2f923cd@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev> <494511.patch.7f64a2f923cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#discussion_r2862327001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ++ httpx.optional-dependencies.http2;
> +
> +  # Upstream pins `uv_build>=0.8.3,<0.9.0`, but nixpkgs ships `uv-build` 0.9.x.
> +  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
> +  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'

```suggestion
      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
```
