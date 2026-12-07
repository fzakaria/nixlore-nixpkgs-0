From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Mon, 07 Dec 2026 07:55:19 +0000
Message-ID: <589174.rc4822370843@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4800787998@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4800787998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4822370843
X-GitHub-Login: l0b0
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

It's an unrecoverable error, so it's probably best to throw an error, yes. Otherwise it'll throw _later_ in the code, and it will be harder to debug.
