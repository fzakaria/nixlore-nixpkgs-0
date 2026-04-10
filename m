From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: fix Darwin build by setting -std=gnu17.
Date: Fri, 10 Apr 2026 15:14:03 +0000
Message-ID: <508619.rc3065137160@nixpkgs.nixlore.dev>
In-Reply-To: <508619.rc3064839510@nixpkgs.nixlore.dev>
References: <508619@nixpkgs.nixlore.dev> <508619.rc3064839510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508619#discussion_r3065137160
X-GitHub-Login: sepointon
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

Also I have no idea if `stdenv.hostPlatform` is right or if it wants the build platform instead, which is another virtue for unconditionality.
