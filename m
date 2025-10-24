From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:52:19 +0000
Message-ID: <445672.rc2461952572@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454476052@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454476052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461952572
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -802,8 +889,19 @@ lib.fix (
> [...]
> +          if (doCheck && isCross) then
> +            ''
> +              ${drv.checkPhase}
> +              runHook preHaddock
> +            ''
> +          else
> +            "runHook preHaddock"
> +        }

Done
