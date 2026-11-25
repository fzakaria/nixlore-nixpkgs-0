From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.antspyx: init at 0.6.3
Date: Wed, 25 Nov 2026 01:03:29 +0000
Message-ID: <573660.rc4688772600@nixpkgs.nixlore.dev>
In-Reply-To: <573660.rc4688708469@nixpkgs.nixlore.dev>
References: <573660@nixpkgs.nixlore.dev> <573660.rc4688708469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573660#discussion_r4688772600
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antspyx/default.nix b/pkgs/development/python-modules/antspyx/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    packaging
> +  ];
> +
> +  buildInputs = [
> +    itk
> +    # note VTK is not actually used by this package, but is still required at link time for some reason
> +    # (likely due to the default ITK in Nixpkgs enabling ITKVTKGlue)
> +    vtk

I'm not sure - most expressions that depend on ITK do not depend on VTK and do not trigger this error, so it might be specific to the antspyx CMake config?
