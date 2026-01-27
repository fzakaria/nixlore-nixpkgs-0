From: "c0d3m0nky" <c0d3m0nky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: Media keys stopped working on latest 4.13 build on Plasma Wayland
Date: Tue, 27 Jan 2026 20:56:01 +0000
Message-ID: <472462.c3807495160@nixpkgs.nixlore.dev>
In-Reply-To: <472462@nixpkgs.nixlore.dev>
References: <472462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472462#issuecomment-3807495160
X-GitHub-Login: c0d3m0nky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd like to try it, I just copied the previous state of the derivation directly from the repo

```nix
{
  pkgs,
  lib
}:
let
  pname = "plexamp";
  version = "4.12.4";
  src = pkgs.fetchurl {
    url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
    name = "${pname}-${version}.AppImage";
    hash = "sha512-LtYqC4pqX7hA+clUj9UVrp0YWebELULM23SsYlKnVDcYbZn8LJldiOOebS0+SU4RqK1a8Z3Kh4fPJ/HfijP0qw==";
  };
  appimageContents = pkgs.appimageTools.extractType2 {
    inherit pname version src;
  };
in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
    install -m 444 -D ${appimageContents}/plexamp.svg \
      $out/share/icons/hicolor/scalable/apps/plexamp.svg
      substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=${pname}'
      source "${pkgs.makeWrapper}/nix-support/setup-hook"
    wrapProgram "$out/bin/plexamp" \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
  '';
  passthru.updateScript = ./update-plexamp.sh;
  meta = with lib; {
    description = "Beautiful Plex music player for audiophiles, curators, and hipsters";
    homepage = "https://plexamp.com/";
    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/81";
    license = licenses.unfree;
    maintainers = with maintainers; [
      killercup
      redhawk
      synthetica
    ];
    platforms = [ "x86_64-linux" ];
  };
}
```

and imported it directly like this

```nix
(import ./plexamp.prev.nix) { inherit pkgs lib; }
```
