From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 08:11:35 +0000
Message-ID: <541155.rc3577133289@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568199566@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3577133289
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
> @@ -12,12 +12,26 @@
>  let
>    inherit (pkgs) symlinkJoin callPackage mathjax;
>  
> +  isDarwinAarch64 = pkgs.stdenv.hostPlatform.isDarwin && pkgs.stdenv.hostPlatform.isAarch64;
> +
> +  ntl =

Indeed, I've just checked the upstream build script, and they have `NTL_THREADS=off`:  https://github.com/sagemath/sage/blob/80e56eaeb7089cfc5e4e0cc495ba8da43ee0a573/build/pkgs/ntl/spkg-install.in#L102

I think we could do the same for all the platforms. What do you think?
