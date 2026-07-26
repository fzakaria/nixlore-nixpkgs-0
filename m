From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: make unused-but-set-variable non-fatal for gcc 16
Date: Sun, 26 Jul 2026 12:11:07 +0000
Message-ID: <537391.rc3652447447@nixpkgs.nixlore.dev>
In-Reply-To: <537391.rc3652438555@nixpkgs.nixlore.dev>
References: <537391@nixpkgs.nixlore.dev> <537391.rc3652438555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537391#discussion_r3652447447
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usrsctp/package.nix b/pkgs/by-name/us/usrsctp/package.nix
> @@ -38,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # GCC 16's unused variable analysis is more advanced, leading to a build
> +  # failure since usrsctp builds with -Wno-error.
> +  # https://github.com/sctplab/usrsctp/pull/744
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=unused-but-set-variable") ];

Ah, it is -Werror, not -Wno-error. I typoed that comment.

I'm a bit conflicted on this; I've been going back and forth. I was talking to some folks in #staging:nixos.org the other day, and there's the idea that while this *can* cause churn on compiler updates, it also can mask genuine issues. This is one of low importance, but there are certainly warnings that expose real bugs, such as potential overreads (and thus UB, etc. etc.). I'm slowly starting to resolve to the conclusion that unless a package has a history of being problematic or upstream's development practices aren't conducive to avoiding churn (e.g. if they have many compiler-version dependent flags or something), it might be better to keep it so that we can take a look and triage appropriately.

But I don't feel too strongly on this, and if you have a strong preference I'm happy to switch it.
