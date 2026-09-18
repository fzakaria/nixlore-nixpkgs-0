From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Fri, 18 Sep 2026 12:49:25 +0000
Message-ID: <560021.rc4046858133@nixpkgs.nixlore.dev>
In-Reply-To: <560021.rc4043936024@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev> <560021.rc4043936024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#discussion_r4046858133
X-GitHub-Login: tebriel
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

Ok that makes sense. I've tied the releaseTarball to the finalAttrs.version of strawberry itself so they should/will update in lock step so this will work as planned, right?
