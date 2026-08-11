From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Tue, 11 Aug 2026 07:26:24 +0000
Message-ID: <551368.rc3756011225@nixpkgs.nixlore.dev>
In-Reply-To: <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3756011225
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -0,0 +1,96 @@
> [...]
> +    owner = "aws";
> +    repo = "pgactive";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-XkGKhNF9ohfWluKYNGvTRSLgoOp6jYzyaL10BIj0igo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    git

`git` seems to be used for this:

https://github.com/aws/pgactive/blob/4f4627cffcb1051a38469b086c2cd1e179c57f69/meson.build#L67-L76

This could surely use `gitMinimal` instead.


```suggestion
    gitMinimal
```

However, I believe none of that will work anyway, because the fetcher does not leave the `.git` folder in place by default.

I'd say, when switching to make, just create an empty `.distgitrev` file which is used here:

https://github.com/aws/pgactive/blob/4f4627cffcb1051a38469b086c2cd1e179c57f69/Makefile.in#L194
