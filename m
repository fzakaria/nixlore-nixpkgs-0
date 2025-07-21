From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {clang,gcc}_multi: remove manual throws
Date: Mon, 21 Jul 2025 17:53:49 +0000
Message-ID: <426902.rc2219874620@nixpkgs.nixlore.dev>
In-Reply-To: <426902.patch.63e69e434e9f@nixpkgs.nixlore.dev>
References: <426902@nixpkgs.nixlore.dev> <426902.patch.63e69e434e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426902#discussion_r2219874620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5063,20 +5063,26 @@ with pkgs;
> [...]
> +      gcc32 = pkgsi686Linux.gcc;
> +      gcc64 = pkgs.gcc;
> +    }).overrideAttrs
> +      (prevAttrs: {
> +        meta = prevAttrs.meta // {
> +          platforms = [ "x86_64-linux" ];
> +        };
> +      });

Even with this change, the "unsupported system" errors doesn't trigger. It's the assert for `pkgsi686Linux` instead. This leads me to believe... that we didn't need the `throw` in the first place. `clang_multi` would only be available if `pkgsi686Linux.gcc` was available.. and that's only the case on Linux.
