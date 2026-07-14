From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] slimevr: use pnpm 10 and `fetcherVersion` 4
Date: Tue, 14 Jul 2026 23:59:50 +0000
Message-ID: <540896.rc3583463088@nixpkgs.nixlore.dev>
In-Reply-To: <540896.patch.f74443a0c214@nixpkgs.nixlore.dev>
References: <540896@nixpkgs.nixlore.dev> <540896.patch.f74443a0c214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540896#discussion_r3583463088
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
> @@ -99,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
>        loucass003
>      ];
>      platforms = with lib.platforms; darwin ++ linux;
> +    broken = stdenv.hostPlatform.isDarwin;

Currently this package builds on stable, so backporting this would be a regression.
