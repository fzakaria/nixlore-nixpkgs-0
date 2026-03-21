From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: 2601 -> 2603
Date: Sat, 21 Mar 2026 20:22:18 +0000
Message-ID: <498691.rc2970159916@nixpkgs.nixlore.dev>
In-Reply-To: <498691.rc2970086702@nixpkgs.nixlore.dev>
References: <498691@nixpkgs.nixlore.dev> <498691.rc2970086702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498691#discussion_r2970159916
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -183,6 +193,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional withQt qt6.wrapQtAppsHook;
>  
>    buildInputs = [
> +    jemalloc

Apologies, it was kept by mistake when I was updating to the new release before I added jemalloc_glibc submodule to be fetched, it won't build with that jemalloc anyway since it needs specifically the FEX one, so this dependency does nothing. PR to remove it: https://github.com/NixOS/nixpkgs/pull/502021
