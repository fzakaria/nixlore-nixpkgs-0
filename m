From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyedbglib, pymcuprog: use tag, support finalAttrs
Date: Thu, 26 Mar 2026 09:08:28 +0000
Message-ID: <494566.rc2993416901@nixpkgs.nixlore.dev>
In-Reply-To: <494566.patch.f0706e48d665@nixpkgs.nixlore.dev>
References: <494566@nixpkgs.nixlore.dev> <494566.patch.f0706e48d665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494566#discussion_r2993416901
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -16,17 +16,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "microchip-pic-avr-tools";
>      repo = "pyedbglib";
> -    # the repo currently does not tag releases, so using the
> -    # commit ID for now
> -    rev = "9bbeceba942772ef31b9c059b761460a782313e";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```

> If you need to fetch a tag however, you should prefer to use the tag parameter which achieves this in a safer way with less boilerplate. [^1]

[^1]: https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
