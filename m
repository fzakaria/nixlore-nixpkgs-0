From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: fix build, 0.10.3 -> 0.10.5
Date: Fri, 21 Nov 2025 17:28:43 +0000
Message-ID: <463705.rc2550489260@nixpkgs.nixlore.dev>
In-Reply-To: <463705.patch.db2f3c5cc764@nixpkgs.nixlore.dev>
References: <463705@nixpkgs.nixlore.dev> <463705.patch.db2f3c5cc764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463705#discussion_r2550489260
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -121,6 +121,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      local nixGradleFlags=()
>      concatTo nixGradleFlags gradleFlags gradleFlagsArray
>      export NIX_GRADLEFLAGS_COMPILE="''${nixGradleFlags[@]}"
> +
> +    cp packages/app-lib/.env.local packages/app-lib/.env

```suggestion
    cp packages/app-lib/.env.prod packages/app-lib/.env
```

This should be `env.prod` of course for the launcher to load content from modrinth's website :D (fixes the "Unable to read loader tags from any source" error)
