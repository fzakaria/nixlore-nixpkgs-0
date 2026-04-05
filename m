From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: re-add package and NixOS module
Date: Sun, 05 Apr 2026 17:05:42 +0000
Message-ID: <495752.rc3037104103@nixpkgs.nixlore.dev>
In-Reply-To: <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
References: <495752@nixpkgs.nixlore.dev> <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752#discussion_r3037104103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tv/tvheadend/package.nix b/pkgs/by-name/tv/tvheadend/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    # The version detection script `support/version` reads this file if it
> +    # exists, so set it explicitly for tarball builds.
> +    echo ${finalAttrs.version} > rpm/version
> +  '';
> +
> +  postInstall = ''
> +    # Fix scripts shipped by upstream to not rely on a host-provided python3.
> +    for f in $out/bin/tvhmeta $out/bin/tv_meta_tmdb.py $out/bin/tv_meta_tvdb.py; do

```suggestion
    for f in $out/bin/{tvhmeta,tv_meta_tmdb.py,tv_meta_tvdb.py}; do
```
