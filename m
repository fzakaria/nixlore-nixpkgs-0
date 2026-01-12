From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Mon, 12 Jan 2026 13:28:18 +0000
Message-ID: <476936.rc2682280219@nixpkgs.nixlore.dev>
In-Reply-To: <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev> <476936.patch.e22ded9d9fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#discussion_r2682280219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -23,22 +29,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail "PQXX_REGISTER_TEST(test_stream_parses_awkward_strings);" ""
> +
> +    # Disable linting step for tests, it tries to install packages with pip.
> +    substituteInPlace Makefile.am \
> +      --replace-fail "TESTS = tools/lint" ""
> +
> +    # Needed for autoreconfHook
> +    patchShebangs tools/*.py

nit: could be grouped together with the other patchShebangs.
