From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq-abort: fix tests with dramatiq 2.0
Date: Sun, 24 May 2026 14:54:02 +0000
Message-ID: <523523.rc3294834727@nixpkgs.nixlore.dev>
In-Reply-To: <523523.patch.2fe6e3c43a09@nixpkgs.nixlore.dev>
References: <523523@nixpkgs.nixlore.dev> <523523.patch.2fe6e3c43a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523523#discussion_r3294834727
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -22,6 +22,11 @@ buildPythonPackage rec {
>      hash = "sha256-i5vL9yjQQambG8m6RDByr7/j8+PhDdLsai3pDrH1A4Q=";
>    };
>  
> +  patches = [
> +    # https://github.com/Flared/dramatiq-abort/pull/38
> +    ./dramatiq-2.0-stub-broker-fail-fast.patch
> +  ];

I was advised elsehwere to use fetchpatch2 which I did in https://github.com/NixOS/nixpkgs/pull/444673/changes#diff-3045d215fd4e849ac8cc4f2878fca3e53b06b33ccd7e3c11e74718c656789b5cR26-R34 for this specific patch. Can you use that for this PR?
