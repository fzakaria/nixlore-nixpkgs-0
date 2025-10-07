From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 07 Oct 2025 05:29:58 +0000
Message-ID: <445672.rc2409411922@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2409411922
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,79 @@
> [...]
>  
> +  crossSupport = rec {
> +    emulator = stdenv.hostPlatform.emulator buildPackages;
> +
> +    # This is a silly workaround to avoid infinite recursion.
> +    # We don't know which packages need template haskell, so we always need iserv-proxy for the host
> +    # but then that package also has dependencies which would themselves need iserv-proxy.
> +    # TODO: grab host iserv-proxy from the "original" package set without TH support, then have host TH support on the "real" package set.

How would I go about doing this without too much pain?
