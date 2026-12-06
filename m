From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: use system certificate bundle
Date: Sun, 06 Dec 2026 12:20:33 +0000
Message-ID: <589174.rc4816720816@nixpkgs.nixlore.dev>
In-Reply-To: <589174.rc4800803472@nixpkgs.nixlore.dev>
References: <589174@nixpkgs.nixlore.dev> <589174.rc4800803472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589174#discussion_r4816720816
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

The upstream package doesn't use `get_cacert_path_from_environ`: that's a nixpkgs thing. So no one should depend on that.
