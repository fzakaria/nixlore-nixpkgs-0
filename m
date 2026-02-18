From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Wed, 18 Feb 2026 14:14:03 +0000
Message-ID: <477892.rc2822577136@nixpkgs.nixlore.dev>
In-Reply-To: <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2822577136
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,117 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    fontconfig
> +    openssl
> +  ];

These dependencies were only required to build the tests, not the actual extension. They should have been in `checkInputs` to begin with, but are not required anymore, now that `doCheck = false` unconditionally.
