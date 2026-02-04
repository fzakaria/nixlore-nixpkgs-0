From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Wed, 04 Feb 2026 11:02:52 +0000
Message-ID: <478011.rc2763429628@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.1d300413e84d@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.1d300413e84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2763429628
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/inventree.nix b/nixos/tests/inventree.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mysqlTest = {
> +      services.inventree = {
> +        enable = true;
> +        database.dbtype = "mysql";
> +      };
> +    };
> +  };
> +  testScript = ''

```suggestion
  testScript = ''
    start_all()
```

Adding this will make the test faster as the machines will start in parallel
