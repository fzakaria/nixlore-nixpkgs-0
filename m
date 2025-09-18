From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 21:02:23 +0000
Message-ID: <444054.rc2361193091@nixpkgs.nixlore.dev>
In-Reply-To: <444054.patch.725f147d8991@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.patch.725f147d8991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361193091
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -3,31 +3,34 @@
> [...]
>  
>    configurePhase = ''
>      runHook preConfigure
>  
> -    tar xf ${metis.src}
> -    mv metis-* metis
> -    make config metis_path=metis gklib_path=metis/GKlib prefix=$out
> +    make config metis_path=${metis} gklib_path=${gklib} prefix=$out

```suggestion
    make config metis_path=${metis} gklib_path=${gklib} shared=${if stdenv.hostPlatform.isStatic then "0" else "1"} prefix=$out
```
