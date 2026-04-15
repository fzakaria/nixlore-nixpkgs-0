From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: 6.0.0 crashes with `Settings schema 'org.gtk.Settings.FileChooser' is not installed`
Date: Wed, 15 Apr 2026 09:57:48 +0000
Message-ID: <509315.c4251065684@nixpkgs.nixlore.dev>
In-Reply-To: <509315@nixpkgs.nixlore.dev>
References: <509315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509315#issuecomment-4251065684
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens with me using on gnome 49 as well, same logs, using home manager home.packages. Fixed by wrapping the app with XDG_DATA_DIRS of paths `${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}` and `${gtk3}/share/gsettings-schemas/${gtk3.name}`. 


The fix I used

```nix
mkKritaFixed =
  pkg:
  pkgs.symlinkJoin {
    name = "${lib.getName pkg}-fixed";
    paths = [ pkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram "$out/bin/krita" \
        --prefix XDG_DATA_DIRS : "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
        --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    '';
  };
```

and used it

```nix
 home.packages = with pkgs; [
  (mkKritaFixed krita)
 ];
```

I think [the package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/kr/krita/package.nix) fix would be

```nix
{
  symlinkJoin,
  krita-plugin-gmic,
  gsettings-desktop-schemas,
  gtk3,
  binaryPlugins ? [ krita-plugin-gmic ],
  krita-unwrapped,
}:
symlinkJoin {
  pname = "krita";
  inherit (krita-unwrapped) version buildInputs nativeBuildInputs meta;
  paths = [ krita-unwrapped ] ++ binaryPlugins;
  postBuild = ''
    wrapQtApp "$out/bin/krita" \
      --prefix PYTHONPATH : "$PYTHONPATH" \
      --set KRITA_PLUGIN_PATH "$out/lib/kritaplugins" \
      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
  '';
  passthru = {
    inherit binaryPlugins;
    unwrapped = krita-unwrapped;
  };
}
```

but I am not sure if that is properly accepted as a PR rather than more, core fix, maybe on the krita-unwrapped level, to achieve the same.
