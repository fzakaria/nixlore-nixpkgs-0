From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.13.1 -> 3.33.0
Date: Tue, 10 Nov 2026 19:25:07 +0000
Message-ID: <585902.rc4529474057@nixpkgs.nixlore.dev>
In-Reply-To: <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
References: <585902@nixpkgs.nixlore.dev> <585902.patch.ff920f8c739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585902#discussion_r4529474057
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -85,53 +135,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "tests/test_assemble_channel.py"
> +    # nixpkgs' packaging (26.x) rejects the trailing newline in the parsed
> +    # requirement strings, upstream pins packaging==25.0
> +    "tests/snowpark/test_build.py::test_multiple_different_packages_no_duplicates_detected"
> +    "tests/snowpark/test_build.py::test_split_downloaded_dependencies_handles_duplicates"
> +    # trying to chmod files inside read-only source or trying to get into a tmp dir
> +    "tests/test_config.py::test_too_wide_permissions_on_custom_config_file_causes_warning"
> +    "tests/test_config.py::test_no_error_when_init_from_non_default_config" # bad chmod in tmp

When you have a unique test name at the end, add it to `disabledTests` instead.

Also, have you considered `writableTmpDirAsHomeHook`?
