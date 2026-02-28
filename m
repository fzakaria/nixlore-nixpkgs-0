From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Sat, 28 Feb 2026 20:46:13 +0000
Message-ID: <486691.rc2867872599@nixpkgs.nixlore.dev>
In-Reply-To: <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev> <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#discussion_r2867872599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
> @@ -21,14 +26,24 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      flex
> -    db
> +    database
> +  ]
> +  ++ (lib.optional (dbName == "db") perl); # required by bogoupgrade

```suggestion
  ++ lib.optional (dbName == "db") perl; # required by bogoupgrade
```
