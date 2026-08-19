From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Wed, 19 Aug 2026 14:26:37 +0000
Message-ID: <553976.rc3813868951@nixpkgs.nixlore.dev>
In-Reply-To: <553976.rc3813396129@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev> <553976.rc3813396129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#discussion_r3813868951
X-GitHub-Login: reckenrode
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

I wonder if this is true anymore. I fixed `mig` for Darwin cross-compilation a while back. It doesn’t matter at the moment though because we currently have only one Darwin platform and can’t currently cross-compile to Darwin from Linux.
