From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 09:32:07 +0000
Message-ID: <536489.rc3490661700@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3490661700
X-GitHub-Login: ShamrockLee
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

Files like `README.md` and `LICENSE` could easily become a source of collision if you would like to place these packages in a `buildEnv`-wrapped environment package.
