From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Mon, 13 Jul 2026 05:18:12 +0000
Message-ID: <541155.rc3568199566@nixpkgs.nixlore.dev>
In-Reply-To: <541155.patch.8a9d8cf6d007@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.patch.8a9d8cf6d007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3568199566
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

Are `NTL_THREADS=off` and `NTL_THREAD_BOOST=off` needed to resolve functionality issues? NTL also builds on darwin there: https://hydra.nixos.org/job/nixpkgs/unstable/ntl.aarch64-darwin
