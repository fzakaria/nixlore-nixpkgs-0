From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 12:34:16 +0000
Message-ID: <536489.rc3491712060@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3490661700@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3490661700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3491712060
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

I have updated the helper to allow for an `installTargets` argument which is a list of paths relative to the root of the source that will be copied to the final `$out/share/openscad/libraris/${libName}` dir. This also solves some issues with libs like dotSCAD, which's entrypoint lives under the `src/` dir instead of the root.
