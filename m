From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geojson: use finalAttrs
Date: Fri, 16 Jan 2026 19:34:33 +0000
Message-ID: <480720.rc2699731896@nixpkgs.nixlore.dev>
In-Reply-To: <480720.patch.a519179a9e59@nixpkgs.nixlore.dev>
References: <480720@nixpkgs.nixlore.dev> <480720.patch.a519179a9e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480720#discussion_r2699731896
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -2,22 +2,25 @@
> [...]
>      owner = "jazzband";
>      repo = "geojson";
> -    tag = version;
> +    tag = finalAttrs.version;
>      hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
>    };
>  
> +  disabled = pythonAtLeast "3.14";

https://github.com/jazzband/geojson/pull/240/changes

apparently all tests pass, we can just patch setup.py ?

but also happy with just disabling
