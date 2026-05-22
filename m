From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 17:29:51 +0000
Message-ID: <520696.rc3290197638@nixpkgs.nixlore.dev>
In-Reply-To: <520696.patch.5471a6a1fef4@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev> <520696.patch.5471a6a1fef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#discussion_r3290197638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
> @@ -27,11 +27,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  dependencies =
> +    with python3Packages;
> +    [
> +      readchar
> +      smpclient
> +      typer
> +    ]
> +    ++ lib.concatAttrValues smpclient.optional-dependencies;

```suggestion
    ++ smpclient.optional-dependencies.all;
```
