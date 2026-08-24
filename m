From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:13:32 +0000
Message-ID: <542371.rc3843766593@nixpkgs.nixlore.dev>
In-Reply-To: <542371.rc3839853367@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.rc3839853367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3843766593
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -69,10 +109,83 @@ let
> [...]
> +      "''${commonSwiftFlags[@]}" \
> +      -emit-module -emit-library \
> +      -module-name ${mod.name} -module-link-name ${mod.name} \
> +      -emit-module-path "$buildDir/${mod.name}.swiftmodule" \
> +      ${lib.optionalString (mod ? bridgingHeader) ''-import-objc-header "${mod.bridgingHeader}"''} \
> +      -I "$buildDir" -L "$buildDir" \
> +      -Xlinker -install_name -Xlinker "@rpath/${mod.name}.framework/${mod.name}" \
> +      -lKit ${lib.concatMapStringsSep " " (f: "-framework ${f}") (mod.sysFrameworks or [ ])} \

Addressed in 2b0756b5dd8b. The global `NIX_LDFLAGS` is gone and `IOReport` is expressed through the per-module `libraries` field. `otool -L` on the final bundle shows IOReport only in CPU, GPU, and Sensors.
