From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 14:29:11 +0000
Message-ID: <536489.rc3492445150@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3490661700@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3490661700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3492445150
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    dontBuild = args.dontBuild or true;
> +
> +    installPhase =
> +      args.installPhase or ''
> +        runHook preInstall
> +
> +        mkdir -p "$out/share/openscad/libraries/${libName}"
> +        cp -r . "$out/share/openscad/libraries/${libName}/"

I've been looking at a bunch of libraries available out there and the common denominator is that everybody is doing whatever they want with how they distribute their files. The approach is basically "here are the .scad files, you figure out how to put them under your `libraries` dir" so I think just keeping `installTargets` is what better reflects this.

All of this chaos should probably be resolved when the official package manager comes out, which shouldn't be very long from now. I can commit to taking care of that migration myself.
