From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.23.0 -> 0.23.4
Date: Sun, 24 May 2026 16:49:58 +0000
Message-ID: <523189.rc3294993204@nixpkgs.nixlore.dev>
In-Reply-To: <523189.patch.999528404428@nixpkgs.nixlore.dev>
References: <523189@nixpkgs.nixlore.dev> <523189.patch.999528404428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523189#discussion_r3294993204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -1,6 +1,6 @@
>  {
>    buildPgrxExtension,
> -  cargo-pgrx_0_17_0,
> +  cargo-pgrx, # 0.18.0

When you depend on it, please add the pinned attribute name explicitly in `cargo-pgrx/pinned.nix`, even though it is available as the default.

Essentially the `cargo-pgrx` attribute is the one we provide for users, while the versioned attributes are the ones we use for postgres extensions internally in Nixpkgs.

This avoids breaking pg_search when the default attribute updates.
