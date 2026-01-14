From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Wed, 14 Jan 2026 20:44:49 +0000
Message-ID: <476518.rc2691987088@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2691987088
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  dependencies = [
> +    anyio
> +    httpx
> +    pydantic
> +    pyjwt
> +    typing-extensions
> +  ];

```suggestion
  ]
  ++ httpx.optional-dependencies.http2
  ++ pyjwt.optional-dependencies.crypto;
```

Sorry to barge in, but attempting to run the tests tells me that `h2` is required (via `httpx[http2]`). See e.g. [`gotrue_base_api.py`](https://github.com/supabase/supabase-py/blob/v2.27.0/src/auth/src/supabase_auth/_sync/gotrue_base_api.py#L29).

If `pyproject.toml` doesn't lie, the `crypto` extra of `pyjwt` is required as well.
