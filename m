From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 14:47:01 +0000
Message-ID: <538898.rc3529774578@nixpkgs.nixlore.dev>
In-Reply-To: <538898.rc3527961777@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev> <538898.rc3527961777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898#discussion_r3529774578
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
> @@ -38,13 +40,21 @@ buildPythonPackage rec {
> [...]
>  
>    # numerous test failures on Darwin
>    doCheck = stdenv.hostPlatform.isLinux;
>  
> +  disabledTests = [
> +    # Asserts that instrumentation works with fastapi 0.137+,
> +    # fails on nixpkgs with fastapi 0.136.
> +    "test_mount_inside_included_router_resolves_path"

I looked into amount of rebuilds for fastapi, and decided that it is too much to wait for vllm PR which sits here unmerged since march due to wait for staging :D
