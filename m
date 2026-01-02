From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: several fixes
Date: Fri, 02 Jan 2026 18:28:54 +0000
Message-ID: <475389.rc2658207952@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389#discussion_r2658207952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
> @@ -83,7 +84,18 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = lib.optionals withCli [ versionCheckHook ];
> +  nativeCheckInputs =
> +    lib.optionals
> +      (
> +        withCli
> +
> +        # RuntimeError: cannot cache function '_make_tree': no locator available for file
> +        # '{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py'

Doesn't this mean we should mark the package broken on Darwin?
