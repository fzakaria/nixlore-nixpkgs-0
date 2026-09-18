From: "oliverpool" <oliverpool@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Fri, 18 Sep 2026 04:58:58 +0000
Message-ID: <560021.rc4043936024@nixpkgs.nixlore.dev>
In-Reply-To: <560021.patch.df59774fabab@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.patch.df59774fabab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r4043936024
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
> @@ -37,23 +40,28 @@
> [...]
> +  releaseTarball = fetchurl {
> +    url = "https://github.com/strawberrymusicplayer/strawberry/releases/download/${finalAttrs.version}/strawberry-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-MP6g/fwvnFRJrDDXisL1Qp+14dAlpNHTRz0Q8qvh7yo=";
> +  };
>  
> -  # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
>    postPatch = ''
> +    tar -xOf "${finalAttrs.releaseTarball}" "strawberry-${finalAttrs.version}/src/apicredentials.h" > src/apicredentials.h

If I understand correctly, the content of apicredentials.h will change on each release: the github action of strawberry generates a random encryption key on release and encrypts the (probably unchanged) credentials.

It likely won't be a big issue, just something to be aware.
