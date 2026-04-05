From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 03:51:15 +0000
Message-ID: <506793.rc3036363865@nixpkgs.nixlore.dev>
In-Reply-To: <506793.rc3036248102@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.rc3036248102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036363865
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -607,9 +605,23 @@ let
> [...]
> +                    else
> +                      [ ]
> +                  )
> +                  [
> +                    "build"
> +                    "host"
> +                    "target"
> +                  ]

We can definitely test if that works.

The comment I was looking for was https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270610503

I sort of expect that moving the args around does work, but I will note that `builtins.concatList` could be used like this at a little higher layer if `configurePlatforms` was made into an attrset:

```
configureFlags = if configurePlatforms == defaultConfigurePlatforms then
  configureFlags ++ defaultConfigurePlatformsFlags else
builtins.concatLists [
  configureFlags
  (configurePlatforms.build or  [])
  (configurePlatforms.host or  [])
  (configurePlatforms.target or [])
];
```

That's more like what I was thinking
