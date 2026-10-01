From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smplayer: add flag -Wunused-but-set-variable=0
Date: Thu, 01 Oct 2026 13:23:43 +0000
Message-ID: <569019.rc4155842118@nixpkgs.nixlore.dev>
In-Reply-To: <569019.rc4155659524@nixpkgs.nixlore.dev>
References: <569019@nixpkgs.nixlore.dev> <569019.rc4155659524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569019#discussion_r4155842118
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smplayer/package.nix b/pkgs/by-name/sm/smplayer/package.nix
> @@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  # https://github.com/smplayer-dev/smplayer/issues/1318
> +  env.NIX_CFLAGS_COMPILE = "-Wunused-but-set-variable=0";

It's a better way to express it, I agree with you

Also good catch with `enableParallelBuilding`, I forgot it was a thing, it takes ages without it ^^'
I added it to the `smplayer: add flag -Wno-error=unused-but-set-variable` commit
