From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix building with gcc.arch alderlake
Date: Fri, 05 Sep 2025 07:52:04 +0000
Message-ID: <440281.rc2324373791@nixpkgs.nixlore.dev>
In-Reply-To: <440281.patch.8179c366b2b4@nixpkgs.nixlore.dev>
References: <440281@nixpkgs.nixlore.dev> <440281.patch.8179c366b2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440281#discussion_r2324373791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
> @@ -44,6 +44,12 @@ buildPgrxExtension (finalAttrs: {
>      })
>      # Add feature flags needed for features not yet stabilised in rustc stable
>      ./0002-add-feature-flags.diff
> +  ]
> +  ++ lib.optionals (lib.versionOlder finalAttrs.version "0.5.1") [

Why this conditional? I think that failing to apply the patch is a nice indication of having to drop it after the update.
