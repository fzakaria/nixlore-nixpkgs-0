From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 14:40:27 +0000
Message-ID: <536489.rc3492519378@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3492010272@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3492010272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3492519378
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/wrapper.nix b/pkgs/by-name/op/openscad/wrapper.nix
> @@ -0,0 +1,39 @@
> [...]
> +    # Add the OPENSCADPATH environment variable
> +    makeWrapper ${openscad}/bin/openscad $out/bin/openscad \
> +      --set OPENSCADPATH ${lib.makeSearchPath "share/openscad/libraries" selectedPackages}
> +  '';
> +
> +  passthru = {
> +    unwrapped = openscad;
> +    withPackages = openscad.withPackages;

The same as the python3 one: create a wrapped version of openscad with all its libraries bundled up. Dependency management in the ecosystem is currently very much flawed, since there is no way of pinning per-project dependencies nor specific versions of libraries, all of this could be achieved through the nix ecosystem with dev shells.

And when all of these basic features inevitably come to the OpenSCAD project through their own package manager, this will turn into the declarative way of doing all of those things, just like it is with other languages.
