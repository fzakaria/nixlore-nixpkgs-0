From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 3.4.7 -> 3.5.2
Date: Fri, 03 Oct 2025 16:39:02 +0000
Message-ID: <447219.rc2402580984@nixpkgs.nixlore.dev>
In-Reply-To: <447219.patch.aeeb97eb190a@nixpkgs.nixlore.dev>
References: <447219@nixpkgs.nixlore.dev> <447219.patch.aeeb97eb190a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447219#discussion_r2402580984
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -555,6 +555,17 @@ in
> [...]
> +          -> (builtins.elem config.services.postgresql.package.pkgs.pgvector (
> +            # installedExtensions doesn't exist when when the postgresql package has no extensions
> +            config.services.postgresql.package.installedExtensions or [ ]
> +          ));
> +        message =
> +          "Discourse requires the PostgreSQL pgvector extension. Please extend services.postgresql.package accordingly. "
> +          + "See https://nixos.org/manual/nixos/stable/index.html#module-postgresql for details.";
> +      }

I don't think this should be necessary if we use the `extensions` option of the `postgresql` module. I have a working version here: https://github.com/talyz/nixpkgs/commit/1bc7000da42bc288e6130530514c76c8409ea0d4. Feel free to pull it in.
