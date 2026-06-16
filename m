From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Tue, 16 Jun 2026 20:42:37 +0000
Message-ID: <531455.rc3423910941@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3423910941
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -131,30 +147,217 @@ in
> [...]
> +        # https://python-social-auth.readthedocs.io/en/latest/backends/oidc.html
> +        # From the environment:
> +        SOCIAL_AUTH_OIDC_SECRET = environ.get("OIDC_CLIENT_SECRET")
> +
> +        # From a file:
> +        with open("/run/keys/oidc-client-secret") as fd:
> +          SOCIAL_AUTH_OIDC_SECRET = fd.read().strip()
> +        ```

Nitpick: I think this should go into `example = ''...'';`
