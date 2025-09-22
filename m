From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Mon, 22 Sep 2025 21:04:23 +0000
Message-ID: <445260.rc2370303283@nixpkgs.nixlore.dev>
In-Reply-To: <445260.patch.19041ae3ce33@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.patch.19041ae3ce33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2370303283
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -149,6 +187,8 @@ in
>              default = null;
>              description = ''
>                Path to a file containing the JWT secret.
> +
> +              **Deprecated**: Use `credentials.LLDAP_JWT_SECRET_FILE` instead.

We can't do these deprecations. These are defined upstream in their config file format, and we are just documenting the options, that we're interacting with in the module.

In fact, most (all?) of lldap's supported environment variables are auto-mapped from these options, and I'd consider the config file option to be the primary source. (Your decision to prefer the env var is still correct though, IMO)

See other uses of `freeformType` to get an idea how this works.

What you can do, is add warnings (or assertions in severe cases) where setting these option would interfere with our credential handling. In fact some of them are only documented, so we can mention them in warnings.
