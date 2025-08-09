From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sat, 09 Aug 2025 19:05:11 +0000
Message-ID: <430636.rc2264930243@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3103217027@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3103217027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2264930243
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calamares-nixos/package.nix b/pkgs/by-name/ca/calamares-nixos/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      ln -s ${calamares}/$i $out/$i
> +    done
> +
> +    makeWrapper ${lib.getExe calamares} $out/bin/calamares \
> +      --prefix XDG_DATA_DIRS : ${calamares-nixos-extensions}/share \
> +      --prefix XDG_CONFIG_DIRS : ${calamares-nixos-extensions}/etc \
> +      --add-flag --xdg-config
> +  ''

```suggestion
{
  lib,
  writeShellScriptBin,
  runCommand,
  makeWrapper,
  xdg-utils,
  calamares,
  calamares-nixos-extensions,
}:
let
  xdg-open-nixos = writeShellScriptBin "xdg-open" ''
    /run/wrappers/bin/sudo -u nixos ${xdg-utils}/bin/xdg-open "$@"
  '';
in
runCommand "calamares-wrapped"
  {
    inherit (calamares) version meta;

    nativeBuildInputs = [ makeWrapper ];
  }
  ''
    mkdir -p $out/bin

    cd ${calamares}

    for i in *; do
      if [ "$i" == "bin" ]; then
        continue
      fi
      ln -s ${calamares}/$i $out/$i
    done

    makeWrapper ${lib.getExe calamares} $out/bin/calamares \
      --prefix PATH : ${lib.makeBinPath [ xdg-open-nixos ]} \
      --prefix XDG_DATA_DIRS : ${calamares-nixos-extensions}/share \
      --prefix XDG_CONFIG_DIRS : ${calamares-nixos-extensions}/etc \
      --add-flag --xdg-config
  ''
```
