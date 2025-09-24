From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add a gitConfig argument and a config option to set a default
Date: Wed, 24 Sep 2025 00:53:37 +0000
Message-ID: <443788.rc2373785694@nixpkgs.nixlore.dev>
In-Reply-To: <443788.patch.80d9975bd449@nixpkgs.nixlore.dev>
References: <443788@nixpkgs.nixlore.dev> <443788.patch.80d9975bd449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443788#discussion_r2373785694
X-GitHub-Login: infinisil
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

```suggestion
      gitConfigFile ? config.gitConfigFile,
```

It would be wasteful to call this function for every individual `fetchgit` call. Furthermore, we get the most flexibility by making this be a file directly. Also (but not relevant with this suggestion anymore), the same variable name (`gitConfig`) shouldn't be used for different concepts (the Nix value and the string).

You can implement this with a new internal `config.gitConfigFile` option.
