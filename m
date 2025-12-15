From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 15:34:55 +0000
Message-ID: <469437.rc2619918460@nixpkgs.nixlore.dev>
In-Reply-To: <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.patch.65b04e5fb845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2619918460
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -33,8 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> -  pnpmDeps = pnpm_9.fetchDeps {
> +  pnpmDeps = fetchPnpmDeps {

In this file there's a comment mentioning `pnpm.fetchDeps`, consider updating it to `fetchPnpmDeps`.
