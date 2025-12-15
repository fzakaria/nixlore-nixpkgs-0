From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.10.3 -> 1.13.1
Date: Mon, 15 Dec 2025 14:34:27 +0000
Message-ID: <458076.rc2619694997@nixpkgs.nixlore.dev>
In-Reply-To: <458076.patch.b86eb881c59f@nixpkgs.nixlore.dev>
References: <458076@nixpkgs.nixlore.dev> <458076.patch.b86eb881c59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458076#discussion_r2619694997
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

Is there a reason to explicitly specify these `node esbuild.mjs` calls when they are already part of the upstream `build:${db false}` rules? It could be better served by just combining this all into one `buildPhase` that runs the two build steps of `build:${db false}` and `build:cli` afterward.

Something like this:

```nix
buildPhase = ''
  runHook preBuild

  npm run build:${db false}
  npm run build:cli

  runHook postBuild
'';
```
