From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Mon, 13 Oct 2025 07:25:18 +0000
Message-ID: <451417.rc2425421197@nixpkgs.nixlore.dev>
In-Reply-To: <451417.rc2424890893@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev> <451417.rc2424890893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#discussion_r2425421197
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
> @@ -27,9 +27,7 @@ postgresqlBuildExtension (finalAttrs: {
>      owner = "apache";
>      repo = "age";
>      tag = "PG${lib.versions.major postgresql.version}/v${finalAttrs.version}";
> -    hash =
> -      hashes.${lib.versions.major postgresql.version}
> -      or (throw "Source for Age is not available for ${postgresql.version}");
> +    hash = hashes.${lib.versions.major postgresql.version} or null;
>    };

Ah, right, I had that in a similar case as well. I'd just change meta to use `PG${lib.versions.major postgresql.version}/v${finalAttrs.version}` instead.
