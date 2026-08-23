From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Sun, 23 Aug 2026 23:12:28 +0000
Message-ID: <542371.rc3839853367@nixpkgs.nixlore.dev>
In-Reply-To: <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3839853367
X-GitHub-Login: 4evy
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

Can we scope `-lIOReport` to CPU, GPU, and Sensors? Those are the only modules that use it; `NIX_LDFLAGS` currently links it into everything.

```nix
libraries = [ "IOReport" ];

linkFlags = [ "-lKit" ]
  ++ map (library: "-l${library}") (module.libraries or [ ]);
```
