From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 01:01:22 +0000
Message-ID: <433252.rc2278026738@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2278019676@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2278019676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2278026738
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,8 +13,13 @@
> [...]
> +  vtk,
> +  withVtk ? false,
>  }:
>  
> +let
> +  vtk' = vtk.override { withOcct = false; };
> +in
>  stdenv.mkDerivation rec {

My understanding is that right now this PR is building vtk without occt, then occt with that vtk. If we go by the first approach you stated, wouldn't we end up with an occt that has another occt in its closure? I'm completely fine with this if you are, just curious if this is common practice.
