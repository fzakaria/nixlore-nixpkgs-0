From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Fri, 15 May 2026 05:54:52 +0000
Message-ID: <520015.rc3246178389@nixpkgs.nixlore.dev>
In-Reply-To: <520015.patch.e420724910fc@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev> <520015.patch.e420724910fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#discussion_r3246178389
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photon-geocoder/package.nix b/pkgs/by-name/ph/photon-geocoder/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gradle,
> +  makeWrapper,
> +  jre,
> +  javaOpts ? "-Xms16g -Xmx16g",

So I've been testing importing the planet.jsonl.zst dumps from https://download1.graphhopper.com/public/ , so far it seems like at least 16G is required for somewhat smooth operation, although I still ran into an OOM error on one of my machines that was also doing a kernel compile at the same time. I think when the server is actually running the RAM requirements may be even higher, is there a convenient way to set this at runtime?
