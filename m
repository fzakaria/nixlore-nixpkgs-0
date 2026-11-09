From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 15:44:04 +0000
Message-ID: <575786.rc4514672476@nixpkgs.nixlore.dev>
In-Reply-To: <575786@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#discussion_r4514672476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/1.nix b/pkgs/development/python-modules/anthropic/1.nix
> @@ -0,0 +1,149 @@
> [...]
> +    repo = "anthropic-sdk-python";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8GBcsm/O02QJOZ2dw5e1iMBg/SwqFnP1XL41+wH4lks=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"hatchling==1.26.3"' '"hatchling>=1.26.3"'

```suggestion
      --replace-fail '"hatchling=="' '"hatchling>="'
```
that should be safer for future updates
