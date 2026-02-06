From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Fri, 06 Feb 2026 00:55:48 +0000
Message-ID: <487046.rc2771770452@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.9aa49bff4665@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.9aa49bff4665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2771770452
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -115,16 +117,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -
> -    pnpm build-tracker
> -    pnpm build-app
> -
> -    runHook postBuild
> -  '';
> +  env.SKIP_DB_CHECK = 1;
> +  env.VERCEL = 1;

```suggestion
  env.SKIP_DB_CHECK = 1; # there is no db available at build time
  # TODO: change to SKIP_BUILD_GEO on umami 3.1.0
  # https://github.com/umami-software/umami/issues/4004
  env.VERCEL = 1; # skip geo generation, we handle this manually
```

Could you leave the comments I proposed? It makes it a bit easier to understand why these are set, especially the `VERCEL` one.

We can leave a comment about the issue I just opened upstream as well.
