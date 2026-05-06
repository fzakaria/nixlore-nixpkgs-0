From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 06 May 2026 23:28:25 +0000
Message-ID: <514306.rc3198112974@nixpkgs.nixlore.dev>
In-Reply-To: <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3198112974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -90,6 +103,10 @@ buildPythonPackage (finalAttrs: {
>    };
>  
>    patches = [
> +    (replaceVars ./development_base_path.patch {
> +      inherit (finalAttrs) src;
> +    })

Same, `postPatch`+`substituteInPlace` would be easier here.
