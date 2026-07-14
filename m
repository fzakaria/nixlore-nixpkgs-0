From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 02:01:17 +0000
Message-ID: <541155.rc3575537098@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568199566@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568199566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3575537098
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

In the tests off nixpkgs-26.05-darwin this did resolve real issues; although ntl does build there, it is not usable specifically for the sage dependency and used to break this build. I suspect it has to do with it being used through a Python extension. Let me re-test on master and report if this is still needed.
