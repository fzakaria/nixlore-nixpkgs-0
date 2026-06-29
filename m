From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 13:23:23 +0000
Message-ID: <536489.rc3492010272@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3492010272
X-GitHub-Login: ShamrockLee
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

What is the expected use case of this `withPackages`?
