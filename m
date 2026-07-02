From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 07:15:48 +0000
Message-ID: <536489.rc3511162841@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3511162841
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  invalidPackages = builtins.filter (
> +    pkg: !(builtins.elem (pkg.outPath or "") validOutputs)
> +  ) selectedPackages;
> +
> +in
> +assert lib.assertMsg (builtins.length invalidPackages == 0)
> +  "openscad.withPackages: One or more packages were not selected from the provided package set (did you forget the .ps prefix?).";

I cannot find the checks that enforces `ps: with ps;` instead of `ps: with python3Packages;`. I'm terribly sorry for the incorrect suggestion.

It's still okay if you would like to enforce this assertion, but it would be more convoluted for users to plug in custom OpenSCAD packages. You would need to guide users to use `buildOpenSCADPackage.overrideScope` to insert their own packages.
