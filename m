From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.virtualenv: 21.6.1 -> 21.14.12, python3Packages.python-discovery: 1.4.2 -> 1.6.4
Date: Thu, 22 Oct 2026 21:32:05 +0000
Message-ID: <577206.rc4353756792@nixpkgs.nixlore.dev>
In-Reply-To: <577206.rc4351739810@nixpkgs.nixlore.dev>
References: <577206@nixpkgs.nixlore.dev> <577206.rc4351739810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577206#discussion_r4353756792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -18,16 +19,21 @@
> [...]
>      tag = version;
> -    hash = "sha256-8LOmA1Mhfqbl3hsGZa8tQutjfjEVeDlpOKyVut5rDVI=";
> +    hash = "sha256-Lkjhcs1Bj/ObaTyqVL2wGUvwxTkzL0pX8Ii5hSHdrSA=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace tests/unit/activation/test_bash.py \
> +      --replace-fail '"/bin/bash"' '"${lib.getExe bashNonInteractive}"'

Sure https://github.com/pypa/virtualenv/pull/3468
