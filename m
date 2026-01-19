From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from rec to finalAttrs in buildPythonPackage
Date: Mon, 19 Jan 2026 23:00:19 +0000
Message-ID: <481785.rc2706270800@nixpkgs.nixlore.dev>
In-Reply-To: <481785.patch.995142c170be@nixpkgs.nixlore.dev>
References: <481785@nixpkgs.nixlore.dev> <481785.patch.995142c170be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481785#discussion_r2706270800
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scuba/package.nix b/pkgs/by-name/sc/scuba/package.nix
> @@ -25,7 +25,7 @@ let
>      cargoHash = "sha256-YUYo2B5hzzmDeNiWUC+198Qbz+JPgUJfpAqyPWAXTRA=";
>    };
>  in
> -python3Packages.buildPythonPackage rec {
> +python3Packages.buildPythonPackage (finalAttrs: {
>    pname = "scuba";
>    inherit src version;

The version and src are defined in the outer let binding and inherited into the package (line 30), but then referenced via finalAttrs.version in postPatch (line 46). This creates an inconsistency - the package's version and src attributes come from the outer scope, not from finalAttrs. To properly use the finalAttrs pattern, these should be defined directly within the finalAttrs function argument. However, since src and version are also used in the scubainit build (lines 19-21), this may require a different approach. Consider either: (1) not using finalAttrs for this package since the attributes are shared with scubainit, or (2) restructuring to calculate version in the outer let and then reference it inside finalAttrs without using inherit.
