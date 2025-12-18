From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:21:04 +0000
Message-ID: <434461.rc2630649083@nixpkgs.nixlore.dev>
In-Reply-To: <434461.patch.af47bd53b675@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.patch.af47bd53b675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630649083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greenback/default.nix b/pkgs/development/python-modules/greenback/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Use anyio and asyncio from synchronous code";
> +    homepage = "https://github.com/oremanj/greenback";
> +    changelog = "https://github.com/oremanj/greenback/blob/${src.rev}/CHANGES.rst";
> +    license = licenses.mit;
> +    maintainers = [ ];
> +  };

We just got rid of all `meta = with lib` in a treewide, let's not introduce more of them:


```suggestion
  meta = {
    description = "Use anyio and asyncio from synchronous code";
    homepage = "https://github.com/oremanj/greenback";
    changelog = "https://github.com/oremanj/greenback/blob/v${version}/CHANGES.rst";
    license = lib.licenses.mit;
    maintainers = [ ];
  };
```

(also fixed the changelog after the above `rev` -> `tag` change)
