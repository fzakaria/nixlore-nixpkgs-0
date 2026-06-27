From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: init at 1.0.0
Date: Sat, 27 Jun 2026 09:49:03 +0000
Message-ID: <524062.rc3485793567@nixpkgs.nixlore.dev>
In-Reply-To: <524062.rc3485432333@nixpkgs.nixlore.dev>
References: <524062@nixpkgs.nixlore.dev> <524062.rc3485432333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524062#discussion_r3485793567
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchPnpmDeps,
> +  nodejs,
> +  nix-update-script,
> +  pnpm_8,

Thanks for the heads up. I'm aware of #529286 and have been looking into migrating away from pnpm_8.

The constraint is that v1.0.0 ships lockfileVersion: '6.0' (pnpm 8 format), which pnpm 9, 10, and 11 all reject - so a straight version swap isn't possible for this tag. The upstream main branch already has a lockfileVersion: '9.0' lockfile compatible with pnpm 10, but hasn't been tagged yet.

Will give upstream one more week to tag v1.0.1 - if not, will bump to an unstable snapshot of main with pnpm_10 + fetcherVersion = 4, which will address both #529286 and #529285 in one shot.
