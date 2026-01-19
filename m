From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patroni: cleanup and split deps into optional-dependencies (among other pre-requisite items)
Date: Mon, 19 Jan 2026 10:10:55 +0000
Message-ID: <480738.rc2704100623@nixpkgs.nixlore.dev>
In-Reply-To: <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev> <480738.patch.cd28ed9229db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738#discussion_r2704100623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
> @@ -1,55 +1,83 @@
> [...]
> -  versionCheckHook,
> -  nixosTests,
>    nix-update-script,
> -  writableTmpDirAsHomeHook,
> +  nixosTests,
> +  versionCheckHook,
> +
> +  # upstream requires one of: pyscopg, psycopg2, psycopg2-binary

```suggestion
  # upstream requires one of: psycopg, psycopg2
```
psycopg2-binary is a stupid variant for their wheels. It does never apply to nixpkgs and aliases to psycopg2 https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/psycopg2-binary/default.nix

Then I am not sure why we should prefer version 2 over 3, so this can entirely go.
