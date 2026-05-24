From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.numpy: remove references to dev outputs
Date: Sun, 24 May 2026 10:47:54 +0000
Message-ID: <523485.rc3294289050@nixpkgs.nixlore.dev>
In-Reply-To: <523485.patch.96615b43f868@nixpkgs.nixlore.dev>
References: <523485@nixpkgs.nixlore.dev> <523485.patch.96615b43f868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523485#discussion_r3294289050
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -103,12 +104,18 @@ buildPythonPackage (finalAttrs: {
>      ln -s ${finalAttrs.finalPackage.passthru.cfg} site.cfg
>    '';
>  
> +  postBuild = ''
> +    remove-references-to -t ${blas} build/numpy/__config__.py
> +    remove-references-to -t ${lapack} build/numpy/__config__.py

That's great, thanks! Could you please change it to `lapack.dev` & `blas.dev`? I think it will still work and be a bit more accurate and self-explanatory.
