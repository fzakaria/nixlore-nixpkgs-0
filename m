From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Sun, 06 Dec 2026 12:22:24 +0000
Message-ID: <589174.rc4816727069@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4800787998@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4800787998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4816727069
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I wasn't sure the best way to handle non-existence. Do you think raising an exception would be the best solution?
