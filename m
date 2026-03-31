From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.freud: cleanup, fix
Date: Tue, 31 Mar 2026 07:57:54 +0000
Message-ID: <504816.rc3014176293@nixpkgs.nixlore.dev>
In-Reply-To: <504816.rc3014123140@nixpkgs.nixlore.dev>
References: <504816@nixpkgs.nixlore.dev> <504816.rc3014123140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504816#discussion_r3014176293
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
> @@ -65,37 +63,42 @@ buildPythonPackage rec {
> [...]
>    preCheck = ''
> -    cp -R tests $out/${python.sitePackages}/freud/tests
> -    cd $out
> +    rm -rf freud
>    '';
>  
> +  disabledTests = [
> +    # AttributeError: module 'scipy.special' has no attribute 'sph_harm'

Indeed! My backlog is enormous lately, and I'm trying to fix as many packages as possible... If you have the time, please don't hesitate to open an issue.
