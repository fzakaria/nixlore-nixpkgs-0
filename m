From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:38:51 +0000
Message-ID: <506793.rc3036227820@nixpkgs.nixlore.dev>
In-Reply-To: <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036227820
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -607,9 +605,17 @@ let
> [...]
> +                    [ buildPlatformConfigureFlag ]
> +                  else if p == "host" && elem p configurePlatforms then
> +                    [ hostPlatformConfigureFlag ]
> +                  else if p == "target" && elem p configurePlatforms then
> +                    [ targetPlatformConfigureFlag ]
> +                  else
> +                    [ ]
> +                ) [ "build" "host" "target" ]

We can do simpler
```nix
builtins.concatMap (
p:
if p == "build" then
  [ buildPlatformConfigureFlag ]
else if p == "host" then
  [ hostPlatformConfigureFlag ]
else if p == "target" then
  [ targetPlatformConfigureFlag ]
else
  [ ]
) configurePlatforms
```
But it will cost us 39k rebuilds due to this type of thing
```diff
< "--with-libgpg-error-prefix=... --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu")
> "--with-libgpg-error-prefix=... --host=x86_64-unknown-linux-gnu --build=x86_64-unknown-linux-gnu")
```
