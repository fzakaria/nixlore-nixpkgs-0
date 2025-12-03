From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-{web,desktop}: 1.12.3 -> 1.12.6
Date: Wed, 03 Dec 2025 10:34:09 +0000
Message-ID: <465374.rc2584548125@nixpkgs.nixlore.dev>
In-Reply-To: <465374.patch.d45d12e45162@nixpkgs.nixlore.dev>
References: <465374@nixpkgs.nixlore.dev> <465374.patch.d45d12e45162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465374#discussion_r2584548125
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
> @@ -50,6 +57,12 @@ stdenv.mkDerivation (
>        runHook preBuild
>  
>        export VERSION=${finalAttrs.version}
> +
> +      pushd packages/shared-components
> +      yarnOfflineCache=${offlineCacheSharedComponents} yarnConfigHook

Could you maybe use `finalAttrs.offlineCacheSharedComponents` so that this can be overridden?
