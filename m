From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sat, 06 Dec 2025 20:58:16 +0000
Message-ID: <467747.rc2595445142@nixpkgs.nixlore.dev>
In-Reply-To: <467747.rc2595312837@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.rc2595312837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595445142
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    aioresponses
> +    country-list
> +    freezegun
> +    pytest-asyncio
> +    pytest-cov

Unfortunately, both `mypyllant` and `mypyllant-component` packages hard-code the `--cov` option in `pyproject.toml`:
1. [`mypyllant`](https://github.com/signalkraft/myPyllant/blob/419f34e0b589a86dd33e1efc1b840269dcecd0bb/pyproject.toml#L64)
2. [`mypyllant-component`](https://github.com/signalkraft/mypyllant-component/blob/7239965e21c7b64200a5e16056ef737ec7ab4d5a/pyproject.toml#L59)

I tried adding the `--no-cov` option, but that just resulted in the following error:
```
> __main__.py: error: unrecognized arguments: --cov=src --no-cov
```

I decided not to patch away the `--cov` option from `pyproject.toml`, but do let me know if you think I should. I'll leave `pytest-cov` in for now.
