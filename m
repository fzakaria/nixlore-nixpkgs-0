From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixDarwinDylibNames: use `callPackage`; use `targetPackages.stdenv.cc` for targetPrefix
Date: Sun, 20 Jul 2025 10:43:16 +0000
Message-ID: <425994.rc2217759405@nixpkgs.nixlore.dev>
In-Reply-To: <425994.patch.ec28f43a92c2@nixpkgs.nixlore.dev>
References: <425994@nixpkgs.nixlore.dev> <425994.patch.ec28f43a92c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425994#discussion_r2217759405
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -892,11 +892,18 @@ with pkgs;
> [...]
> +    {
> +      lib,
> +      stdenv,
> +      makeSetupHook,
> +    }:
> +    makeSetupHook {
> +      name = "fix-darwin-dylib-names-hook";
> +      substitutions = { inherit (stdenv.cc) targetPrefix; };

If `stdenv.cc.targetPrefix == darwin.binutils.targetPrefix`, then I don't understand where the rebuilds come from. `fixDarwinDylibNames` should eval to the same, right?
