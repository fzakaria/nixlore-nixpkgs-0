From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 09:21:36 +0000
Message-ID: <536489.rc3490591337@nixpkgs.nixlore.dev>
In-Reply-To: <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.patch.5906cd4bb06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3490591337
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +        mkdir -p "$out/share/openscad/libraries/${libName}"
> +        cp -r . "$out/share/openscad/libraries/${libName}/"
> +
> +        runHook postInstall
> +      '';
> +  }
> +)

How about adapting `lib.extendMkDerivation`?

```suggestion
lib.extendMkDerivation {
  constructDrv = stdenvNoCC.mkDerivation;
  extendDrvArgs =
    finalAttrs:
    {
      pname,
      version,
      libName ? pname,
      ...
    }@args:

    {
      inherit
        pname
        version
        libName
        ;

      name = "openscad-package-${finalAttrs.pname}-${finalAttrs.version}";

      installPhase = args.installPhase or ''
        runHook preInstall

        mkdir -p "$out/share/openscad/libraries/$libName"
        cp -r . "$out/share/openscad/libraries/$libName"

        runHook postInstall
      '';
    };
}
```
