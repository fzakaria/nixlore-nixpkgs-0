From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Fri, 04 Dec 2026 14:02:55 +0000
Message-ID: <589174.rc4800803472@nixpkgs.nixlore.dev>
In-Reply-To: <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.patch.20e136c56566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4800803472
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204140255.2vAxfC7JzO6pTMBJWCnczbmBam6ioEfhAsmE88RuVog@z>

> diff --git a/pkgs/development/python-modules/certifi/core.py b/pkgs/development/python-modules/certifi/core.py
> @@ -0,0 +1,35 @@
> [...]
> +    "/etc/ssl/ca-bundle.pem",
> +    "/etc/ssl/certs/ca-bundle.crt",
> +    "/etc/pki/tls/certs/ca-bundle.crt",
> +    "/etc/ssl/cert.pem",
> +)
> +
> +@functools.cache
> +def _system_ca_bundle() -> str:

Shouldn't this use the same `get_cacert_path_from_environ` name as the original, in case someone depends on that API?
