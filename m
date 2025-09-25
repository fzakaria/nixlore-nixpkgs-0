From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add a gitConfig argument and a config option to set a default
Date: Thu, 25 Sep 2025 08:31:18 +0000
Message-ID: <443788.rc2378237025@nixpkgs.nixlore.dev>
In-Reply-To: <443788.rc2373785694@nixpkgs.nixlore.dev>
References: <443788@nixpkgs.nixlore.dev> <443788.rc2373785694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443788#discussion_r2378237025
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -64,6 +66,8 @@ lib.makeOverridable (
>        fetchTags ? false,
>        # make this subdirectory the root of the result
>        rootDir ? "",
> +      # GIT_CONFIG_GLOBAL (as a string)
> +      gitConfig ? lib.generators.toGitINI config.gitConfig,

This makes it a bit more difficult to avoid setting `GIT_CONFIG_GLOBAL` _only_ if the config is non-empty. I think it's fine to always set it though.
