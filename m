From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Wed, 19 Aug 2026 13:29:15 +0000
Message-ID: <553976.rc3813396129@nixpkgs.nixlore.dev>
In-Reply-To: <553976.patch.ae9d4825c05b@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.patch.ae9d4825c05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3813396129
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curl/package.nix b/pkgs/by-name/cu/curl/package.nix
> @@ -3,13 +3,33 @@
> [...]
> +          # disable gss because of: undefined reference to `k5_bcmp'
> +          # a very sad story re static: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
> +          !isStatic
> +        &&
> +          # the "mig" tool does not configure its compiler correctly. This could be
> +          # fixed in mig, but losing gss support on cross compilation to darwin is
> +          # not worth the effort.
> +          !(isDarwin && (stdenv.buildPlatform != stdenv.hostPlatform))

nit: I think we should just refer to `curlMinimal.meta.broken` and omit the comments here otherwise.
