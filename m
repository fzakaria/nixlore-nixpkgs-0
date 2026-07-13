From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 13 Jul 2026 06:57:58 +0000
Message-ID: <536489.rc3568601095@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.576a3ba1e86f@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.576a3ba1e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3568601095
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
> @@ -209,16 +211,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            echo "import(\"cube.3mf\");" | openscad -o cube-import.3mf -
> +            mv cube-import.3mf $out
> +          '';
> +    };
> +    withPackages = callPackage ./wrapper.nix (
> +      { openscad = finalAttrs.finalPackage; }
> +      // lib.optionalAttrs (openscadPackages != null) { inherit openscadPackages; }
> +    );

```suggestion
    withPackages = callPackage ./wrapper.nix {
      openscad = finalAttrs.finalPackage;
      inherit openscadPackages;
    };
```
