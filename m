From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.smolagents: 1.21.3 -> 1.23.0; fix python3.14 build
Date: Sun, 11 Jan 2026 21:44:19 +0000
Message-ID: <477978.rc2680345149@nixpkgs.nixlore.dev>
In-Reply-To: <477978.rc2680304575@nixpkgs.nixlore.dev>
References: <477978@nixpkgs.nixlore.dev> <477978.rc2680304575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477978#discussion_r2680345149
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -157,6 +159,14 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Requires optional "blaxel" dependencies
> +    "test_blaxel_executor_instantiation_with_blaxel_sdk"
> +    "test_blaxel_executor_custom_parameters"
> +    "test_blaxel_executor_cleanup"
> +    # Requires optional "modal" dependencies
> +    "test_sandbox_lifecycle"
> +    # TypeError: 'function' object is not subscriptable
> +    "test_stream_to_gradio_memory_step"

1. Made `pytest-timeout` darwin-only
2. Moved these exclusions to darwin-only and tested on both
3. Fixed up `optional-dependencies` as long as I'm there.
