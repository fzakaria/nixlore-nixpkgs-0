From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Mon, 15 Dec 2025 17:13:09 +0000
Message-ID: <469437.rc2620211632@nixpkgs.nixlore.dev>
In-Reply-To: <469437.rc2619918460@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev> <469437.rc2619918460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#discussion_r2620211632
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

That's fair, I didn't think about that. ~~Looking at CI, `sharkey` already needs a rebuild~~ I looked at the wrong CI artifact, it doesn't need rebuild.
