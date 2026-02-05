From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Thu, 05 Feb 2026 18:23:31 +0000
Message-ID: <487046.rc2770529304@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.9aa49bff4665@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.9aa49bff4665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2770529304
X-GitHub-Login: diogotcorreia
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

I don't think I agree with this.
While it *works*, it is much harder to read and figure out what is going on.
Additionally, I don't think pnpm enforces any ordering for this, so if `build-db-client` doesn't finish quickly enough for some reason, then `build-app` will fail.

I took a look at umami again, and it seems like we can get away with `pnpm run build` if we set some env variables (and maybe apply a patch?).

If you set:
```nix
  env.SKIP_DB_CHECK = "1"; # there is no db available at build time
  env.VERCEL = "1"; # skip geo generation, we handle this manually
```
Then the build succeeds without setting `pnpmBuildScript` (i.e., by calling `pnpm run build`). The `VERCEL` variable seems a bit scuffed, so I've [opened an issue upstream](https://github.com/umami-software/umami/issues/4004), but for now it should work fine.
