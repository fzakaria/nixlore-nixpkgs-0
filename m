From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 16:38:23 +0000
Message-ID: <469437.rc2620105970@nixpkgs.nixlore.dev>
In-Reply-To: <469437.rc2619918460@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.rc2619918460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2620105970
X-GitHub-Login: Scrumplex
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

Changing that comment would cause a rebuild and I wanted to avoid that in the treewide. It's within a `buildPhase` string
