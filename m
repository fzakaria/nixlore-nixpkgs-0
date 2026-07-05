From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 05 Jul 2026 03:29:16 +0000
Message-ID: <498040.rc3524239620@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3524239620
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
> @@ -38,13 +40,20 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    # numerous test failures on Darwin
>    doCheck = stdenv.hostPlatform.isLinux;
>  
> +  disabledTests = [
> +    # doesn't pass with nixpkgs fastapi/starlette versions
> +    "test_mount_inside_included_router_resolves_path"

I have no idea what's wrong here, here it returns 404 instead of 200

https://github.com/trallnag/prometheus-fastapi-instrumentator/blob/c1c1fb645ce3b28d538413a9ac18cc7559c0c385/tests/test_instrumentator_included_router.py#L258-L289
