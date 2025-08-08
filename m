From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql18Packages: fix build or mark as broken
Date: Fri, 08 Aug 2025 07:42:00 +0000
Message-ID: <429371.rc2262185233@nixpkgs.nixlore.dev>
In-Reply-To: <429371@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371#discussion_r2262185233
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix b/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix
> @@ -9,18 +9,18 @@
> [...]
> +    tag = "REL${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
> +    hash = "sha256-RrG7qeX0NQ4cq6N+9uVfalNW+HfiSt4wcjeZjInnfgE=";
>    };
>  
> -  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=REL(.*)" ]; };
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=REL(\\d+)_(\\d+)_(\\d+)" ];
> +  };

Adjusting the update script (+ the update) is already part of #422133 - for 3 other related packages as well.
