From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 11:50:02 +0000
Message-ID: <541155.rc3578676428@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568199566@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3578676428
X-GitHub-Login: t0yv0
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

Seems reasonable.
