From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipe-guess: 0.2.1 -> 0.3.1
Date: Fri, 19 Dec 2025 00:33:41 +0000
Message-ID: <443712.rc2633138857@nixpkgs.nixlore.dev>
In-Reply-To: <443712.rc2608586407@nixpkgs.nixlore.dev>
References: <443712@nixpkgs.nixlore.dev> <443712.rc2608586407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443712#discussion_r2633138857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swipe-guess/package.nix b/pkgs/by-name/sw/swipe-guess/package.nix
> @@ -2,32 +2,29 @@
> [...]
>    '';
>  
> -  postInstall = ''
> -    install -Dm555 swipeGuess -t $out/bin
> -  '';
> +  nativeBuildInputs = [ scdoc ];
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];

I think PREFIX should be empty and DESTDIR should be $out.
