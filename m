From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: fix build, 0.10.3 -> 0.10.5
Date: Fri, 21 Nov 2025 17:42:10 +0000
Message-ID: <463705.rc2550520068@nixpkgs.nixlore.dev>
In-Reply-To: <463705.rc2550489260@nixpkgs.nixlore.dev>
References: <463705@nixpkgs.nixlore.dev> <463705.rc2550489260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463705#discussion_r2550520068
X-GitHub-Login: gepbird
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

Ooh thanks :)

I did basically zero research on this and just guessed: I was thinking of `local` like local machine, that will run for the end user and `prod` as a production *server* (since it's a monorepo with all their code?). But `local` is more like `dev` in most projects.
