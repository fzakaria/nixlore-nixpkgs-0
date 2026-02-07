From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: refactor, mainly switch to finalAttrs pattern
Date: Sat, 07 Feb 2026 04:30:12 +0000
Message-ID: <487760.rc2776998663@nixpkgs.nixlore.dev>
In-Reply-To: <487760.patch.e0db916f05ba@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev> <487760.patch.e0db916f05ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760#discussion_r2776998663
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
> @@ -56,11 +50,15 @@ buildNpmPackage {
> [...]
> -    ./package.json.patch
> -    ./turbo.json.patch
> -  ];
> +  env = {
> +    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
> +    PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_6}/lib/libquery_engine.node";
> +    PRISMA_QUERY_ENGINE_BINARY = "${prisma-engines_6}/bin/query-engine";
> +    PRISMA_SCHEMA_ENGINE_BINARY = "${prisma-engines_6}/bin/schema-engine";

We should take the opportunity to switch these to `lib.getExe'`.
