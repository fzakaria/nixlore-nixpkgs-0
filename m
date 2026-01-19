From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from rec to finalAttrs in buildPythonPackage
Date: Mon, 19 Jan 2026 23:00:19 +0000
Message-ID: <481785.rc2706270795@nixpkgs.nixlore.dev>
In-Reply-To: <481785.patch.995142c170be@nixpkgs.nixlore.dev>
References: <481785@nixpkgs.nixlore.dev> <481785.patch.995142c170be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481785#discussion_r2706270795
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tesh/package.nix b/pkgs/by-name/te/tesh/package.nix
> @@ -3,7 +3,7 @@
>  let
>    version = "0.3.2";
>  in
> -python3Packages.buildPythonPackage rec {
> +python3Packages.buildPythonPackage (finalAttrs: {
>    pname = "tesh";
>    inherit version;

The version is defined in the outer let binding and inherited into the package, but then referenced via finalAttrs.version in the src block. This creates an inconsistency - the package's version attribute comes from the outer scope (line 8), not from finalAttrs. To properly use the finalAttrs pattern, the version should be defined directly within the finalAttrs function argument, not inherited from an outer scope. Either remove the finalAttrs pattern for this package or move the version definition inside the function.
