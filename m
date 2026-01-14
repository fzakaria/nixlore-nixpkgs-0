From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Wed, 14 Jan 2026 20:09:11 +0000
Message-ID: <476532.rc2691880558@nixpkgs.nixlore.dev>
In-Reply-To: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2691880558
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  build-system = [ uv-build ];
> +
> +  dependencies = [
> +    strenum
> +    yarl
> +    httpx
> +  ];

```suggestion
    httpx
  ] ++ httpx.optional-dependencies.http2;
```

As per the project's [`pyproject.toml`](https://github.com/supabase/supabase-py/blob/v2.27.0/src/functions/pyproject.toml#L16).
