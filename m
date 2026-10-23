From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Fri, 23 Oct 2026 12:35:51 +0000
Message-ID: <576573.rc4359563894@nixpkgs.nixlore.dev>
In-Reply-To: <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev> <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573#discussion_r4359563894
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pip-certifi-override.py b/pkgs/development/interpreters/python/pip-certifi-override.py
> @@ -0,0 +1,28 @@
> [...]
> +    ):
> +        if path and _nix_os.path.isfile(path):
> +            return path
> +    return None
> +
> +
> +def where() -> str:
> +    return _nix_system_bundle() or _nix_vendored_where()

Do we really want to fallback to the vendored certs? We could also fallback to the the cacert package.
