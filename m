From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 18:40:05 +0000
Message-ID: <575786.rc4516521898@nixpkgs.nixlore.dev>
In-Reply-To: <575786.patch.d73ecc99b67e@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev> <575786.patch.d73ecc99b67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#discussion_r4516521898
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -38,19 +40,19 @@
> [...]
> -    hash = "sha256-SWZ00mY28wgL4lgtfDVMmhZct5f8rbfU2NXepwwEadY=";
> +    hash = "sha256-w/hQKC74BvWah8bDRgeNsmipk95p36K3J3fQPe/Jj4E=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail '"hatchling==1.26.3"' '"hatchling>=1.26.3"'
> +      --replace-fail '"hatchling=="' '"hatchling>="'

> substituteStream() in derivation python3.14-anthropic-2.3.0: ERROR: pattern \\"hatchling==\\" doesn't match anything in file 'pyproject.toml'


```suggestion
      --replace-fail 'hatchling==' 'hatchling>='
```
