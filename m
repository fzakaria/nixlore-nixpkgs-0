From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: expose callPackage
Date: Fri, 31 Oct 2025 08:41:49 +0000
Message-ID: <457116.rc2480537005@nixpkgs.nixlore.dev>
In-Reply-To: <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
References: <457116@nixpkgs.nixlore.dev> <457116.patch.30ba7d34a2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457116#discussion_r2480537005
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -354,6 +354,27 @@ self: super: {
> [...]
> +  {
> +    postgresql_custom = self.postgresql_17.withPackages (ps: [
> +      ps.pg_repack
> +      ps.postgis
> +      (ps.callPackage ./my-extension.nix { })
> +    ]);
> +  }
> +```

I'm surprised why this doesn't fail nixfmt, which also runs on code blocks in the docs. It certainly seems to do some odd indentation (I assume that was no intended).

Maybe just split these into two code blocks?
