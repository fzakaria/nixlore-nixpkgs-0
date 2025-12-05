From: "agustinmista" <agustinmista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.forge: incompatible with gnome 49 in 25.11
Date: Fri, 05 Dec 2025 22:08:24 +0000
Message-ID: <466772.c3618771200@nixpkgs.nixlore.dev>
In-Reply-To: <466772@nixpkgs.nixlore.dev>
References: <466772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466772#issuecomment-3618771200
X-GitHub-Login: agustinmista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue. Note that forcing the extension via:

```nix
dconf.settings."org/gnome/shell".disable-extension-version-validation = true
```

Allows it to be enabled despite being unsupported in GNOME 49 but, unfortunately, it's looking really borked and barely functional on my system😢

EDIT: the following derivation fetches the latest version directly from GitHub, which contains some fixes for GNOME 49. I found this one to work much better than the one currently in nixpkgs (which is fetched from the GNOME extensions repository). Hope it helps until a new version compatible with GNOME 49 is officially released 😃 

```nix
{
  pkgs,
  stdenv,
  fetchFromGitHub,
  ...
}:
let
  uuid = "forge@jmmaranan.com";
  pname = "forge";
  version = 49;
  src = fetchFromGitHub {
    owner = "forge-ext";
    repo = "forge";
    rev = "701e7587e88fd51cc10e0f2fc5124ac61c82cf1c";
    sha256 = "sha256-yKBH4Hv4b0CUVubsfs8a8fg3nIuogvGp5DJT/HjBcns=";
  };
in
stdenv.mkDerivation {
  inherit src;
  pname = "gnome-shell-extension-${pname}";
  version = toString version;
  nativeBuildInputs = [ pkgs.buildPackages.glib ];
  buildPhase = ''
    runHook preBuild
    if [ -d schemas ]; then
      glib-compile-schemas --strict schemas
    fi
    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/gnome-shell/extensions/
    cp -r -T . $out/share/gnome-shell/extensions/${uuid}
    # The makefile autogenerates a lib/prefs/metadata.js with a list of
    # developers. We can just hardcode an empty one to avoid that step.
    echo "export const developers = []" > \
      $out/share/gnome-shell/extensions/${uuid}/lib/prefs/metadata.js
    runHook postInstall
  '';
}
```
