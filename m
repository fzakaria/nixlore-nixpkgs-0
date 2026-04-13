From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use ty for typechecking test driver package instead of mypy
Date: Mon, 13 Apr 2026 21:07:08 +0000
Message-ID: <509654.rc3075824654@nixpkgs.nixlore.dev>
In-Reply-To: <509654.patch.85d58871aebc@nixpkgs.nixlore.dev>
References: <509654@nixpkgs.nixlore.dev> <509654.patch.85d58871aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509654#discussion_r3075824654
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -72,13 +72,13 @@ buildPythonApplication {
> [...]
> +    ty
>    ];
>  
>    checkPhase = ''
> -    echo -e "\x1b[32m## run mypy\x1b[0m"
> -    mypy test_driver extract-docstrings.py
> +    echo -e "\x1b[32m## run ty\x1b[0m"
> +    ty check test_driver extract-docstrings.py

```suggestion
    ty check --error-on-warning test_driver extract-docstrings.py
```

Do we want to be even stricter? FWIW, I always use this flag in my projects.
