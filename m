From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 13:52:06 +0000
Message-ID: <536489.rc3492195588@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3490661700@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3490661700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3492195588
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

> This also solves some issues with libs like dotSCAD, which's entrypoint lives under the `src/` dir instead of the root.

You may want to take an `openscadRoot` in this case. `openscadRoot = "src"` suits this use case.

We already have `sourceRoot`, but you also need files at the project root (to place the LICENSE file in the output or to run tests) so `sourceRoot` is not an option.
