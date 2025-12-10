From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Wed, 10 Dec 2025 16:08:17 +0000
Message-ID: <451424.rc2607286754@nixpkgs.nixlore.dev>
In-Reply-To: <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.patch.e6fd1262842e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2607286754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,49 @@
> +{
> +  lib ? import ../../lib,
> +  trace ? false,
> +}:
> +
> +let

with the other comment above in mind:


```suggestion
{
  trace ? false,
}:

let
  pkgs = import ../.. { config = import ./packages-config.nix; };
  inherit (pkgs) lib;
```

(then apply the function below with this `pkgs` already)

Aka: Why do we even need to pass the path to nixpkgs in - we will never evaluate a `packages-info.nix` from *one* checkout with a package set from a _different_ checkout, right?
