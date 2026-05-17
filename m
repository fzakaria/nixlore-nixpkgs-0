From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: use cctools libtool on darwin to fix node-sass build
Date: Sun, 17 May 2026 11:38:50 +0000
Message-ID: <521010.rc3254555554@nixpkgs.nixlore.dev>
In-Reply-To: <521010.rc3253275123@nixpkgs.nixlore.dev>
References: <521010@nixpkgs.nixlore.dev> <521010.rc3253275123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521010#discussion_r3254555554
X-GitHub-Login: delafthi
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

I'm not sure. The standard pattern is usually `hostPlatform`. I only use `buildPlatform` in conjunction with `canExecute`.
