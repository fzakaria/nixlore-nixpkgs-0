From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rembg: 2.0.69 -> 2.0.72
Date: Sun, 11 Jan 2026 15:03:49 +0000
Message-ID: <478840.rc2679683389@nixpkgs.nixlore.dev>
In-Reply-To: <478840.rc2679629015@nixpkgs.nixlore.dev>
References: <478840@nixpkgs.nixlore.dev> <478840.rc2679629015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478840#discussion_r2679683389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rembg/default.nix b/pkgs/development/python-modules/rembg/default.nix
> @@ -83,16 +96,27 @@ buildPythonPackage rec {
> [...]
> +  nativeCheckInputs =
> +    lib.optionals
> +      (
> +        withCli
> +
> +        # RuntimeError: cannot cache function '_make_tree': no locator available for file
> +        # '{{storeDir}}/lib/python3.13/site-packages/pymatting/util/kdtree.py'
> +        && !stdenv.hostPlatform.isDarwin

Thanks for the heads up. Fixed!
