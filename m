From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppPlanc: fixed build
Date: Tue, 19 Aug 2025 03:49:34 +0000
Message-ID: <434525.rc2283990298@nixpkgs.nixlore.dev>
In-Reply-To: <434525.patch.fec90a65ab5f@nixpkgs.nixlore.dev>
References: <434525@nixpkgs.nixlore.dev> <434525.patch.fec90a65ab5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434525#discussion_r2283990298
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2454,6 +2454,22 @@ let
> [...]
> +        preConfigure = ''
> +          mkdir -p src/build/hwloc-prefix/src
> +          ln -s ${hwlocSrc} src/build/hwloc-prefix/src/hwloc-2.12.1.tar.gz
> +        '';
> +        nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.cmake pkgs.which ];
> +        buildInputs = attrs.buildInputs ++ [ pkgs.hdf5.dev ];
> +      });
> +

```suggestion
    RcppPlanc =
      old.RcppPlanc.overrideAttrs (attrs: {
        preConfigure = ''
          mkdir -p src/build/hwloc-prefix/src
          ln -s ${pkgs.hwloc.src} src/build/hwloc-prefix/src/hwloc-${pkgs.hwloc.version}.tar.gz
        '';
        nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.cmake pkgs.which ];
        buildInputs = attrs.buildInputs ++ [ pkgs.hdf5.dev ];
      });

```
