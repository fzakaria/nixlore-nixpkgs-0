From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Mon, 28 Sep 2026 14:08:16 +0000
Message-ID: <462231.rc4123111951@nixpkgs.nixlore.dev>
In-Reply-To: <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev> <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#discussion_r4123111951
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/umap.nix b/nixos/modules/services/web-apps/umap.nix
> @@ -0,0 +1,528 @@
> [...]
> +    from django.core.management.utils import get_random_secret_key
> +
> +    if not getattr(umap.settings, "SECRET_KEY", None):
> +        tmp = "${secretKeyFile}.tmp"
> +        with open(tmp, "w") as f:
> +            f.write("SECRET_KEY=" + shlex.quote(get_random_secret_key()))
> +        os.replace(tmp, "${secretKeyFile}")
> +  '';

Can't most o the secrets handling be done by a combination of systemd-credentials and just reading the contents in `settings.py` with some python code?

That way, we don't have to deal with environment files potentially leaking a secret key by storing it in the state dir (if one is generated automatically, this is probably needed, but when secrets are only available under `/run`, this may actually be a security downgrade.
