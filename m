From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: preserve stdenv adapter composition
Date: Thu, 13 Aug 2026 21:47:08 +0000
Message-ID: <552016.rc3779350887@nixpkgs.nixlore.dev>
In-Reply-To: <552016.rc3778461601@nixpkgs.nixlore.dev>
References: <552016@nixpkgs.nixlore.dev> <552016.rc3778461601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552016#discussion_r3779350887
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4963,40 +5001,93 @@ with pkgs;
> [...]
> +              in
> +              if stdenvArgs == { } then ccacheStdenv else ccacheStdenv.override stdenvArgs
> +            else
> +              ccacheStdenv'.override evaluatedArgs;
> +          overrideCcache =
> +            newArgs:
> +            makeOverridableCcacheStdenv (
> +              args // (if builtins.isFunction newArgs then newArgs args else newArgs)

:facepalm: for some reason I read this as  `then newArgs else newArgs` and thought you made a typo. Well aware of this pattern, appreciate the explanation
