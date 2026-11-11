From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:37:24 +0000
Message-ID: <586342.rc4542442190@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542428160@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542428160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542442190
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
> -    python3Packages.sip
> -    python3Packages.tomli
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    copyDesktopItems
> +    sip
> +    tomli

This can be dropped too, the upstream's build logic only import this when `tomllib` is missing (aka python < `3.11`), nixpkgs' default `python3` is `py3.14`.
