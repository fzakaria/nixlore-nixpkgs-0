From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Thu, 05 Feb 2026 22:30:43 +0000
Message-ID: <487046.rc2771438436@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc2770529304@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc2770529304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2771438436
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -115,16 +117,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    pnpm build-db-client # prisma generate
> -
> -    pnpm build-tracker
> -    pnpm build-app
> -
> -    runHook postBuild
> -  '';
> +  pnpmBuildScript = "/build-(db-client|tracker|app).*/";

Sounds good.
