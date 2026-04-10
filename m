From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: fix Darwin build by setting -std=gnu17.
Date: Fri, 10 Apr 2026 15:24:28 +0000
Message-ID: <508619.rc3065189093@nixpkgs.nixlore.dev>
In-Reply-To: <508619.rc3064839510@nixpkgs.nixlore.dev>
References: <508619@nixpkgs.nixlore.dev> <508619.rc3064839510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508619#discussion_r3065189093
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gts/package.nix b/pkgs/by-name/gt/gts/package.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [ gettext ];
>    propagatedBuildInputs = [ glib ];
>  
> +  env = {
> +    # Doesn't build on Darwin with -std=gnu23.
> +    NIX_CFLAGS_COMPILE = "-std=gnu17";
> +  };
> +

> Also I have no idea if stdenv.hostPlatform is right or if it wants the build platform instead, which is another virtue for unconditionality.

Just grepping through `nixpkgs` I can't find any occurrences of `stdenv.buildPlatform` being used in that case so I think it's fine being like this.
