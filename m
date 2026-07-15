From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.beets: plugin improvements
Date: Wed, 15 Jul 2026 16:11:25 +0000
Message-ID: <541746.rc3588917355@nixpkgs.nixlore.dev>
In-Reply-To: <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev> <541746.patch.5c0ea6b2d536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746#discussion_r3588917355
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -334,7 +345,11 @@ buildPythonPackage (finalAttrs: {
> [...]
>          };
>          limit = { };
> -        listenbrainz = { };
> +        listenbrainz.singlePluginTestConfig = ''
> +          listenbrainz:
> +            token: test
> +            username: test
> +        '';

```suggestion
        listenbrainz.singlePluginTestConfig = {
          token = "test";
          username = "test";
        };
```
