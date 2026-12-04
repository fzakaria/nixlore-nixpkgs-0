From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Fri, 04 Dec 2026 14:01:29 +0000
Message-ID: <589174.rc4800787998@nixpkgs.nixlore.dev>
In-Reply-To: <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4800787998
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204140129.Y2HXO3KoXiqV-d1z0VSPdDmrjcXLCrzPjzwrStbLf9I@z>

> diff --git a/pkgs/development/python-modules/certifi/core.py b/pkgs/development/python-modules/certifi/core.py
> @@ -0,0 +1,35 @@
> [...]
> +)
> +
> +@functools.cache
> +def _system_ca_bundle() -> str:
> +    for path in _SYSTEM_CA_BUNDLES:
> +        if os.path.exists(path):
> +            return path
> +    return _SYSTEM_CA_BUNDLES[0]

Why return a bundle which you've just determined does not exist?
