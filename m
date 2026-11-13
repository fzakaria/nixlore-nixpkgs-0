From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Fri, 13 Nov 2026 17:59:59 +0000
Message-ID: <586824.rc4566818500@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4551738213@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4551738213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4566818500
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -82,18 +89,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    datalab-capsule
>      fastapi
>      guidata
> +    jedi
>      numpy
>      packaging
>      pandas
> +    pip

This was added very recently in https://github.com/DataLab-Platform/DataLab/pull/418.

From [plugins docs](https://datalab-platform.com/en/features/advanced/plugins.html#about-plugins), the plugin installation works on my nixos system, this feature explicitly allows offline installation of plugins, they installed into `~/.config/.DataLab_v1/installed_plugins`, not touching global `site-packages` or following symlinks/indirectly messing with `/nix/store` in anyway.

I tested it with a simple example and seems to me like it's safe to leave it in for now. Once we have some datalab plugins we can package in nixpkgs, we can rethink about this again.
