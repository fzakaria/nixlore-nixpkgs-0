From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Wed, 07 Jan 2026 19:45:22 +0000
Message-ID: <476936.rc2669853239@nixpkgs.nixlore.dev>
In-Reply-To: <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2669853239
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    postgresql
> +    postgresqlTestHook
> +  ];
> +
>    postPatch = ''
>      patchShebangs ./tools/splitconfig.py
> +
> +    # Disable some tests that always fail -- unclear why.

I should updat this comment and check if I can update the hook to create utf8 databases.
