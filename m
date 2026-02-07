From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit: set pname
Date: Sat, 07 Feb 2026 11:09:07 +0000
Message-ID: <486678.rc2777429507@nixpkgs.nixlore.dev>
In-Reply-To: <486678.patch.3429827f2477@nixpkgs.nixlore.dev>
References: <486678@nixpkgs.nixlore.dev> <486678.patch.3429827f2477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486678#discussion_r2777429507
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -665,6 +665,7 @@ let
>        installedExtensions = f postgresql.pkgs;
>        finalPackage = buildEnv {
>          name = "${postgresql.pname}-and-plugins-${postgresql.version}";
> +        inherit (postgresql) pname version;

Let's just do:


```suggestion
        pname = "${postgresql.pname}-and-plugins";
        inherit (postgresql) version;
```
