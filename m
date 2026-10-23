From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svelte-check: prune deps before install
Date: Fri, 23 Oct 2026 16:04:02 +0000
Message-ID: <577647.rc4361572825@nixpkgs.nixlore.dev>
In-Reply-To: <577647.rc4358654149@nixpkgs.nixlore.dev>
References: <577647@nixpkgs.nixlore.dev> <577647.rc4358654149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577647#discussion_r4361572825
X-GitHub-Login: pyrox0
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

Good catch!
