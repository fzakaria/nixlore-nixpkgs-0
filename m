From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Sun, 12 Jul 2026 17:27:34 +0000
Message-ID: <536489.rc3566768952@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511162841@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511162841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3566768952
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

Would you still like to keep this assertion?
