From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixDarwinDylibNames: use `callPackage`; use `targetPackages.stdenv.cc` for targetPrefix
Date: Tue, 22 Jul 2025 22:02:00 +0000
Message-ID: <425994.rc2223911994@nixpkgs.nixlore.dev>
In-Reply-To: <425994.rc2217759405@nixpkgs.nixlore.dev>
References: <425994@nixpkgs.nixlore.dev> <425994.rc2217759405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425994#discussion_r2223911994
X-GitHub-Login: philiptaron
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

It _does_ eval the same... except on static builds, where it evals to the empty string using `stdenv.cc`.
