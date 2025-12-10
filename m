From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Justfile: Initialise Justfile with common commands
Date: Wed, 10 Dec 2025 16:31:26 +0000
Message-ID: <467740.rc2607375494@nixpkgs.nixlore.dev>
In-Reply-To: <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev> <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740#discussion_r2607375494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/Justfile b/Justfile
> @@ -0,0 +1,42 @@
> [...]
> +# - https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts
> +#
> +# Updates a package and creates its update commit
> +update_and_commit PACKAGE:
> +	nix-shell maintainers/scripts/update.nix \
> +	  --argstr commit true \
> +	  --argstr skip-prompt true \
> +	  --argstr package {{PACKAGE}}

Many people just use nix-update, which is a preference question and some things might better work with one or the other. For me neither would work and I have wrapped nix-update with some extra logic to eg detect the version regex for some packages I maintain.
