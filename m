From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 12:45:24 +0000
Message-ID: <481916.rc2708203821@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.39f7c161fd6e@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.39f7c161fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708203821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
> @@ -21,6 +22,10 @@ buildPythonPackage rec {
>      hash = "sha256-Ym0r92xCh+DNpFexqPlRVgcDGYNvnaJHEs5/RMaUr+s=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./darwin-no-doctest.patch

Use `pytestFlags` instead.
