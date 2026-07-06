From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 10:01:06 +0000
Message-ID: <538898.rc3527961777@nixpkgs.nixlore.dev>
In-Reply-To: <538898.patch.41321233001a@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev> <538898.patch.41321233001a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898#discussion_r3527961777
X-GitHub-Login: doronbehar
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

I understand that you are mostly trying to help and hence asking you to do more work but you are aware that in principle we should be updating `fastapi` to 0.137` right? Maybe it is not that hard and can be done straight to `master` or `staging-next`?
