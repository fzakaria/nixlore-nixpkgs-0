From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Tue, 13 Jan 2026 07:22:12 +0000
Message-ID: <476936.rc2685170510@nixpkgs.nixlore.dev>
In-Reply-To: <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2685170510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
>    postPatch = ''
> +    # Disable some tests that always fail -- our postgresqlTestHook initializes the database with the default (ASCII) encoding.
> +    substituteInPlace test/unit/test_stream_from.cxx \
> +      --replace-fail "PQXX_REGISTER_TEST(test_stream_from_parses_awkward_strings);" ""
> +    substituteInPlace test/unit/test_stream_query.cxx \
> +      --replace-fail "PQXX_REGISTER_TEST(test_stream_parses_awkward_strings);" ""

This is not needed anymore after #479043, right?
