From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svelte-check: prune deps before install
Date: Fri, 23 Oct 2026 10:40:23 +0000
Message-ID: <577647.rc4358654149@nixpkgs.nixlore.dev>
In-Reply-To: <577647.patch.75e59da7c449@nixpkgs.nixlore.dev>
References: <577647@nixpkgs.nixlore.dev> <577647.patch.75e59da7c449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577647#discussion_r4358654149
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
> @@ -55,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    pnpm install --filter=svelte-check... --frozen-lockfile --offline --force --ignore-scripts
> +    rm -rf node_modules packages/*/node_modules
> +    pnpm install --filter=svelte-check... --prod --frozen-lockfile --offline --force --ignore-scripts

This breaks svelte-check: svelte is a dev/peer dependency of svelte-check, so the --prod flag removes it, but the bundle still requires it at runtime

  ```
  $ nix run github:NixOS/nixpkgs/pull/577647/head#svelte-check -- --version
  Error: Cannot find module 'svelte/compiler'
  ```

This fixes it for me:

  ```suggestion
      cp -rL packages/svelte-check/node_modules/svelte "$TMPDIR/svelte"
      rm -rf node_modules packages/*/node_modules
      pnpm install --filter=svelte-check... --prod --frozen-lockfile --offline --force --ignore-scripts
      cp -r "$TMPDIR/svelte" packages/svelte-check/node_modules/svelte
  ```

Tested on aarch64-darwin
