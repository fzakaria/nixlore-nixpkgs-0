From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: add javascript and python runners to the package
Date: Fri, 06 Feb 2026 23:55:39 +0000
Message-ID: <487477.rc2776472264@nixpkgs.nixlore.dev>
In-Reply-To: <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
References: <487477@nixpkgs.nixlore.dev> <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487477#discussion_r2776472264
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -61,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      popd
>  
>      # TODO: use deploy after resolved https://github.com/pnpm/pnpm/issues/5315
> -    pnpm build --filter=n8n
> +    pnpm build --filter=n8n --filter=@n8n/task-runner

> Adding the runners added only 2.34 MB to the closure size. Which might mean I did something wrong because that seem conspicuously wrong lol.

Looks like the task runner package was already built, removing this doesn't change the closure size.
Creating a build graph confirms this dependency: `pnpm run build --filter=n8n --graph=build-graph.dot`

```suggestion
    pnpm build --filter=n8n
```
