From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:26:52 +0000
Message-ID: <585902.rc4529491901@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529491901
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    # Tests for upstream's own installers and release channel tooling,
> +    # irrelevant for nixpkgs and need curl, openssl, /dev/tty, etc.
> +    "tests/packaging"
> +    "tests/test_assemble_channel.py"
> +    # nixpkgs' packaging (26.x) rejects the trailing newline in the parsed
> +    # requirement strings, upstream pins packaging==25.0
> +    "tests/snowpark/test_build.py::test_multiple_different_packages_no_duplicates_detected"
> +    "tests/snowpark/test_build.py::test_split_downloaded_dependencies_handles_duplicates"

You don't need any of this. Leave the `tests/snowpark` block intact.
