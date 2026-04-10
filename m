From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gts: fix Darwin build by setting -std=gnu17.
Date: Fri, 10 Apr 2026 15:12:15 +0000
Message-ID: <508619.rc3065127901@nixpkgs.nixlore.dev>
In-Reply-To: <508619.rc3064839510@nixpkgs.nixlore.dev>
References: <508619@nixpkgs.nixlore.dev> <508619.rc3064839510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508619#discussion_r3065127901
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

My logic was that it's probably also borked on Linux (the target C standard is unlikely to vary by platform), but it's being masked somehow or just gets lucky and doesn't trigger an error case and there's value in making configuration simple and uniform. But I'm a bit worried by the rebuild damage so I'll conditionalise it and make dealing with Linux breakage a future person problem.
