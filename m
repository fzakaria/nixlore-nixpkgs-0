From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix cross
Date: Sat, 16 May 2026 14:03:21 +0000
Message-ID: <462500.rc3252903072@nixpkgs.nixlore.dev>
In-Reply-To: <462500.patch.8a93a5d60f68@nixpkgs.nixlore.dev>
References: <462500@nixpkgs.nixlore.dev> <462500.patch.8a93a5d60f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462500#discussion_r3252903072
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -93,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    ./boot-strap --prefix=$out -o . op=install
> +    install -Dm755 bmake $out/bin/bmake
> +    install -Dm644 bmake.1 $man/share/man/man1/bmake.1
> +    mkdir -p $out/share/mk
> +    cp -r mk/* $out/share/mk/

Needs a comment saying why we're doing this manually, or somebody will try to change it back.
