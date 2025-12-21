From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 2.5.6 -> 2.6.3
Date: Sun, 21 Dec 2025 20:59:40 +0000
Message-ID: <472362.rc2638104933@nixpkgs.nixlore.dev>
In-Reply-To: <472362.patch.73d52e1ccbe5@nixpkgs.nixlore.dev>
References: <472362@nixpkgs.nixlore.dev> <472362.patch.73d52e1ccbe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472362#discussion_r2638104933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -85,6 +77,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    buildFlags = [ "--package=cli" ];
>  
> +  # Disable the default feature `upgrade` (which controls the self-update subcommand and update checks)
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "__vendored_zlib_ng"

Would be nice if we could use our zlib-ng in a next PR if possible.
