From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.10.3 -> 1.13.1
Date: Tue, 16 Dec 2025 20:15:25 +0000
Message-ID: <458076.rc2624606706@nixpkgs.nixlore.dev>
In-Reply-To: <458076.rc2619694997@nixpkgs.nixlore.dev>
References: <458076@nixpkgs.nixlore.dev> <458076.rc2619694997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458076#discussion_r2624606706
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -65,11 +59,19 @@ buildNpmPackage (finalAttrs: {
> [...]
> +  npmBuildScript = "next:build";
>  
> -  postBuild = "npm run build:cli";
> +  postBuild = ''
> +    node esbuild.mjs -e server/index.ts -o dist/server.mjs -b $BUILD
> +    node esbuild.mjs -e server/setup/migrations${lib.toSentenceCase (db false)}.ts -o dist/migrations.mjs
> +    npm run build:cli
> +  '';

Yeah, I don't like having to do this either, but `npmBuildScript` does not support specifying multiple build scripts to my knowledge. Also, `forjego` does this in its own package definition for the frontend, so it's not unprecedented.

Also, IMHO building the CLI should not be part of `postBuild` since `build:cli` is building one of the main artifacts in `bin/`, so it's more of a semantic difference than anything else, I suppose.
