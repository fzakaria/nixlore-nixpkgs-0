From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: add back justStaticExecutables and fix Paths references on aarch64-darwin
Date: Fri, 05 Jun 2026 06:54:47 +0000
Message-ID: <528142.rc3360920663@nixpkgs.nixlore.dev>
In-Reply-To: <528142.patch.c41681c9ed14@nixpkgs.nixlore.dev>
References: <528142@nixpkgs.nixlore.dev> <528142.patch.c41681c9ed14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528142#discussion_r3360920663
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -294,12 +294,6 @@ self: super:
> [...]
>      warp = overrideCabal (drv: {
>        __darwinAllowLocalNetworking = true;
> -      # These fail in darwin sandbox with:
> -      #   Network.SendFile.MacOS.sendloopHeader: permission denied (Operation not permitted)
> -      testFlags = drv.testFlags or [ ] ++ [
> -        "--skip=/Response/range requests/"
> -        "--skip=/Response/partial files/"
> -      ];

You accidentally removed some stuff from `warp`, which causes the rebuild.
