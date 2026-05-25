From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: use cctools libtool on darwin to fix node-sass build
Date: Mon, 25 May 2026 03:28:21 +0000
Message-ID: <521010.rc3295910618@nixpkgs.nixlore.dev>
In-Reply-To: <521010.rc3253275123@nixpkgs.nixlore.dev>
References: <521010@nixpkgs.nixlore.dev> <521010.rc3253275123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521010#discussion_r3295910618
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
> @@ -42,7 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python311
>      libsass
>    ]
> -  ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

I looked at every use of `cctools.libtool`, and they are all conditioned on hostPlatform being darwin. That's not conclusive that this one needs to be hostPlatform, but I can't test because cross is broken on a dependency (tcl).
