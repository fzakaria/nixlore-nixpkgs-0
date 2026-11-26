From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: re-add package and NixOS module
Date: Thu, 26 Nov 2026 19:53:40 +0000
Message-ID: <495752.rc4712853684@nixpkgs.nixlore.dev>
In-Reply-To: <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
References: <495752@nixpkgs.nixlore.dev> <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752#discussion_r4712853684
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tv/tvheadend/package.nix b/pkgs/by-name/tv/tvheadend/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    echo ${finalAttrs.version} > rpm/version
> +  '';
> +
> +  postInstall = ''
> +    # Fix scripts shipped by upstream to not rely on a host-provided python3.
> +    for f in $out/bin/tvhmeta $out/bin/tv_meta_tmdb.py $out/bin/tv_meta_tvdb.py; do
> +      substituteInPlace "$f" \
> +        --replace-fail '#! /usr/bin/env python3' '#!${pythonEnv}/bin/python3'

Is this really necessary? Shouldn't this be dealt with in `fixupPhase`?
