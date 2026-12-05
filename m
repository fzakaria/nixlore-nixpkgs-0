From: "FlorianB-DE" <FlorianB-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord: can't display participants cam and screen shares
Date: Sat, 05 Dec 2026 01:02:41 +0000
Message-ID: <597743.c7428879170@nixpkgs.nixlore.dev>
In-Reply-To: <597743@nixpkgs.nixlore.dev>
References: <597743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597743#issuecomment-7428879170
X-GitHub-Login: FlorianB-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, a wrap around the discord pkg looks like:
```nix
# Discord from nixpkgs, with Cisco OpenH264 2.5.1 restored on launch.
# Discord 1.0.159's decoder dlopens libopenh264-2.5.1-linux64.7.so, then its
# own startup cleanup deletes that file as unused and keeps OpenH264 2.7.0.
# Screen share and camera video then fail with Error 2012. The launcher puts
# the file back and replaces it again if Discord deletes it while running.
{ pkgs }:

let
  inherit (pkgs) lib;

  openh264Discord = pkgs.runCommand "libopenh264-2.5.1-linux64.7.so" {
    src = pkgs.fetchurl {
      url = "https://ciscobinary.openh264.org/libopenh264-2.5.1-linux64.7.so.bz2";
      hash = "sha256-guQ224YGQz4/gjx//zJpxDs7o/ElEKhR73sVa4CtGxE=";
    };
    nativeBuildInputs = [ pkgs.bzip2 ];
  } ''
    bunzip2 -c "$src" > "$out"
  '';
in
pkgs.symlinkJoin {
  name = "discord";
  paths = [ pkgs.discord ];
  nativeBuildInputs = [ pkgs.makeShellWrapper ];
  postBuild = ''
    for bin in discord Discord; do
      rm -f "$out/bin/$bin"
      makeWrapper ${pkgs.discord}/bin/$bin "$out/bin/$bin" \
        --run ${lib.escapeShellArg ''
          cache="''${XDG_CONFIG_HOME:-$HOME/.config}/discord/discord_asset_cache/openh264"
          dest="$cache/libopenh264-2.5.1-linux64.7.so"
          src=${openh264Discord}
          mkdir -p "$cache"
          cp -f "$src" "$dest"
          chmod 644 "$dest"
          (
            while [ -d /proc/$PPID ]; do
              if [ ! -f "$dest" ]; then
                cp -f "$src" "$dest" || true
                chmod 644 "$dest" || true
              fi
              ${pkgs.inotify-tools}/bin/inotifywait -q -t 1 -e delete -e moved_from "$cache" >/dev/null 2>&1 || true
            done
          ) &
        ''}
    done
  '';
}

```
