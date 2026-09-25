From: "bear-dev" <bear-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Fri, 25 Sep 2026 22:42:10 +0000
Message-ID: <543013.c5840660449@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-5840660449
X-GitHub-Login: bear-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just finished testing Orca with the OBN plugin. It does work for me:
```
# Orca Slicer with Open Bamboo Networking plugin (https://github.com/ClusterM/open-bamboo-networking)
{
  pkgs,
  lib,
  unstable,
  ...
}: let
  version = "2.2.0";
  abiVersion = "02.03.00";
  pluginVersion = "${abiVersion}.99";

  openBambooNetworking = pkgs.fetchurl {
    url = "https://github.com/ClusterM/open-bamboo-networking/releases/download/v${version}/obn-linux-x64.tar.gz";
    hash = "sha256-WBUTftBLatyhreoASzZt/H9JQQmRrpdikIx0FOpUGbg=";
  };
in {
  home.packages = [unstable.orca-slicer];

  # Auto-install Open Bamboo Networking on rebuild
  home.activation.installOpenBambooNetworking = lib.hm.dag.entryAfter ["writeBoundary"] ''
    ORCA_CONFIG="$HOME/.config/OrcaSlicer"
    ORCA_PLUGINS="$ORCA_CONFIG/plugins"
    ORCA_CONF="$ORCA_CONFIG/OrcaSlicer.conf"

    if [ -d "$ORCA_CONFIG" ]; then
      run mkdir -p "$ORCA_PLUGINS"

      # Extract and install plugin
      PATH="${pkgs.gzip}/bin:$PATH" run ${pkgs.gnutar}/bin/tar -xzf ${openBambooNetworking} -C /tmp
      run cp /tmp/obn-linux-x64/lib/v${abiVersion}/libbambu_networking.so "$ORCA_PLUGINS/libbambu_networking_${pluginVersion}.so"
      run cp /tmp/obn-linux-x64/lib/v${abiVersion}/libBambuSource.so "$ORCA_PLUGINS/" 2>/dev/null || true
      run cp /tmp/obn-linux-x64/lib/v${abiVersion}/liblive555.so "$ORCA_PLUGINS/" 2>/dev/null || true
      run rm -rf /tmp/obn-linux-x64

      # Patch config if exists with OBN plugin version
      if [ -f "$ORCA_CONF" ]; then
        run cp "$ORCA_CONF" "$ORCA_CONF.obn-bak"
        run ${pkgs.jq}/bin/jq --arg ver "${pluginVersion}" '
            .app.installed_networking = "true" |
            .app.network_plugin_version = $ver |
            .app.network_plugin_remind_later = "true"
          ' "$ORCA_CONF" > "$ORCA_CONF.tmp"
        run mv "$ORCA_CONF.tmp" "$ORCA_CONF"
      fi

      verboseEcho "Open Bamboo Networking installed for OrcaSlicer"
    else
      verboseEcho "OrcaSlicer config not found - run OrcaSlicer once first"
    fi
  '';
}
```
