From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Wed, 01 Jul 2026 18:19:04 +0000
Message-ID: <529621.rc3508187346@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3508187346
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +                                        if config ? token_url then lib.toJSON config.token_url else "<not set>"
> +                                      } or
> +                                      `server.connections.${name}.token': ${lib.toJSON config.token}
> +                                      that is *not* null.
> +
> +                                      Hint:
> +                                      `${options.secrets}.server.connections.${name}.token_url' will set
> +                                      `${options.settings}.settings.server.connections.${name}.token_url' for you.

I believe this will duplicate the path when generating the documentation.
```suggestion
                                      `${options.settings}.server.connections.${name}.token_url' for you.
```
