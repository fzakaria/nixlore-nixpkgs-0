From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Mon, 02 Feb 2026 18:09:12 +0000
Message-ID: <476532.rc2755624272@nixpkgs.nixlore.dev>
In-Reply-To: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2755624272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ++ httpx.optional-dependencies.http2;
> +
> +  # Upstream pins `uv_build>=0.8.3,<0.9.0`, but nixpkgs ships `uv-build` 0.9.x.
> +  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
> +  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3,<0.10.0'

```suggestion
      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
```
otherwise it will be broken with the next update and it probably will continue to work
