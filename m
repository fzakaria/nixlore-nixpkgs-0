From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Wed, 18 Feb 2026 21:11:35 +0000
Message-ID: <485993.rc2824490270@nixpkgs.nixlore.dev>
In-Reply-To: <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.patch.961974268bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r2824490270
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    click
> +    typer
> +    dynaconf
> +    colorama
> +    requests
> +    rich
> +    ruamel-yaml
> +    setuptools

```suggestion
```

setuptools is no longer required as runtime dependency: https://gitlab.com/testing-farm/cli/-/commit/f370fafcff31116fe62ff2a922e1fb8f0ac20ded

Looks like the upstream pyproject.toml is not up-to-date.

Maybe we can remove it with:

```nix
pythonRemoveDeps = [ "setuptools" ];
```

What do you think?
