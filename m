From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: add parallel to allow use of '-j' flag
Date: Sat, 14 Feb 2026 15:53:23 +0000
Message-ID: <470747.rc2807614100@nixpkgs.nixlore.dev>
In-Reply-To: <470747.patch.c7da37f0bb83@nixpkgs.nixlore.dev>
References: <470747@nixpkgs.nixlore.dev> <470747.patch.c7da37f0bb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470747#discussion_r2807614100
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
> @@ -40,13 +41,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    ];
>  
>    installTargets = [
>      "install"
>      "dedup"
>    ];
>    makeFlags = [ "DESTDIR=$(out)" ];
> +  enableParallelBuilding = true;

Now it doesn't work (at least on my machine) because `install` may not happen before `dedup`, since they are both done concurrently as part of the `installPhase`.

How about:

```suggestion
  makeFlags = [ "DESTDIR=$(out)" ];
  enableParallelBuilding = true;
  env.PARALLEL = "--no-notice";
  postInstall = "make dedup 'DESTDIR=$(out)'";
```
