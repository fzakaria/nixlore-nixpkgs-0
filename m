From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsnes2: 2.0.12 -> 2.1.0
Date: Mon, 06 Apr 2026 01:44:13 +0000
Message-ID: <503026.rc3037639782@nixpkgs.nixlore.dev>
In-Reply-To: <503026.rc3037637500@nixpkgs.nixlore.dev>
References: <503026@nixpkgs.nixlore.dev> <503026.rc3037637500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503026#discussion_r3037639782
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsnes2/package.nix b/pkgs/by-name/zs/zsnes2/package.nix
> @@ -6,23 +6,26 @@
> [...]
>      pkgsi686Linux.udevCheckHook
>    ];
>  
>    buildInputs = [
> -    pkgsi686Linux.SDL
> +    (pkgsi686Linux.sdl3.overrideAttrs (oldAttrs: {
> +      doCheck = false;
> +    }))

not a blocker here imo, but we may want to move this logic into the sdl3 derivation
