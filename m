From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Mon, 13 Oct 2025 07:48:04 +0000
Message-ID: <451417.rc2425467411@nixpkgs.nixlore.dev>
In-Reply-To: <451417.rc2424890893@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev> <451417.rc2424890893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#discussion_r2425467411
X-GitHub-Login: jopejoe1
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

Dropped the commit removing the throw and added a commit fixing meta.
