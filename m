From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: Remove explicit references to split outputs
Date: Mon, 20 Jul 2026 10:14:00 +0000
Message-ID: <543700.rc3613510259@nixpkgs.nixlore.dev>
In-Reply-To: <543700.patch.82f1434ecbfa@nixpkgs.nixlore.dev>
References: <543700@nixpkgs.nixlore.dev> <543700.patch.82f1434ecbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543700#discussion_r3613510259
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2070,7 +2070,7 @@ let
>      ROracle = old.ROracle.overrideAttrs (attrs: {
>        configureFlags = [
>          "--with-oci-lib=${pkgs.oracle-instantclient.lib}/lib"
> -        "--with-oci-inc=${pkgs.oracle-instantclient.dev}/include"

Is this correct? Maybe you need `lib.getDev` (and perhaps `lib.getLib`) here?
