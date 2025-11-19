From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modest: init at 0-unstable-2021-08-03
Date: Wed, 19 Nov 2025 23:04:40 +0000
Message-ID: <462886.rc2543829589@nixpkgs.nixlore.dev>
In-Reply-To: <462886.patch.10739916efa2@nixpkgs.nixlore.dev>
References: <462886@nixpkgs.nixlore.dev> <462886.patch.10739916efa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462886#discussion_r2543829589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modest/package.nix b/pkgs/by-name/mo/modest/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Fast HTML renderer implemented as a pure C99 library with no outside dependencies";
> +    homepage = "https://github.com/lexborisov/Modest";
> +    license = lib.licenses.lgpl21;
> +    maintainers = [ lib.maintainers.drupol ];
> +    platforms = lib.platforms.all;

if you don't manage to fix the build on darwin:
```suggestion
    platforms = lib.platforms.all;
    badPlatforms = [
      # error: cast to smaller integer type 'mycss_selectors_function_drop_type_t'
      lib.systems.inspect.patterns.isDarwin
    ];
```
