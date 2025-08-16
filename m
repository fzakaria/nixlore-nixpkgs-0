From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 1.2.4
Date: Sat, 16 Aug 2025 23:10:04 +0000
Message-ID: <434311.rc2280639911@nixpkgs.nixlore.dev>
In-Reply-To: <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
References: <434311@nixpkgs.nixlore.dev> <434311.patch.f7770ed60948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434311#discussion_r2280639911
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    runCommand "source" { } ''
> +      cp -R ${repo} $out
> +      chmod -R +w $out
> +      ln -s ${externals} $out/third_party/externals
> +    '';
> +
> +  SKIA_GN_COMMAND = "${gn}/bin/gn";
> +  SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";

```suggestion
  env = {
    SKIA_SOURCE_DIR =
      let
        repo = fetchFromGitHub {
          owner = "rust-skia";
          repo = "skia";
          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
          tag = "m137-0.85.0";
          hash = "sha256-myw3Wc9EpLx/xkTEGN66D+fAQWMPZVKaGb1yP1Z+6Us=";
        };
        # The externals for skia are taken from skia/DEPS
        externals = linkFarm "skia-externals" (
          lib.mapAttrsToList (name: value: {
            inherit name;
            path = fetchgit value;
          }) (lib.importJSON ./skia-externals.json)
        );
      in
      runCommand "source" { } ''
        cp -R ${repo} $out
        chmod -R +w $out
        ln -s ${externals} $out/third_party/externals
      '';

    SKIA_GN_COMMAND = "${gn}/bin/gn";
    SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
  };
```
