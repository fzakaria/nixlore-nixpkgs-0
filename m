From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 03 Mar 2026 20:55:58 +0000
Message-ID: <495303.rc2880438369@nixpkgs.nixlore.dev>
In-Reply-To: <495303.rc2879710145@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.rc2879710145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r2880438369
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -514,9 +577,15 @@ in
> [...]
> +                  password=$(< ${
> +                    if lib.isPath cfg.passwordFile then cfg.passwordFile else cfg.passwordFile.output.path
> +                  }) \
> +                  jwtSecretKeyFile=$(< ${
> +                    if lib.isPath cfg.jwtSecretKey then cfg.jwtSecretKey else cfg.jwtSecretKey.output.path
> +                  }) \
> +                  sessionStoreKeyFile=$(< ${
> +                    if lib.isPath cfg.sessionStoreKey then cfg.sessionStoreKey else cfg.sessionStoreKey.output.path

I agree in principle but I'm not sure I get what you mean. Isn't this the case here? Also note here I tried to be backwards compatible with the stash module in particular.
