From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.qtile-bonsai: 0.5.0 -> 0.6.0
Date: Sat, 13 Sep 2025 20:39:13 +0000
Message-ID: <440121.r3221372649@nixpkgs.nixlore.dev>
In-Reply-To: <440121@nixpkgs.nixlore.dev>
References: <440121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440121#pullrequestreview-3221372649
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with
```sh
{
  local TMP_FILE=$(mktemp config_tmp_XXXXXX.py)

  cat > "$TMP_FILE" <<'EOF'
from libqtile import bar,  widget
from libqtile.config import Key, Screen
from libqtile.lazy import lazy
from libqtile.utils import guess_terminal
from qtile_bonsai import Bonsai, BonsaiBar

mod = "mod4"
terminal = guess_terminal()

keys = [
  Key([mod], "r", lazy.spawncmd()),
  Key([mod], "space", lazy.layout.next()),
  Key([mod], "t", lazy.window.toggle_floating()),
]

layouts = [Bonsai(**{ "window.border_size": 1, "tab_bar.height": 20})]
screens = [
  Screen(top=bar.Bar([
    BonsaiBar(**{"length": 500, "sync_with": "bonsai_on_same_screen", "tab.width": 50}),
    widget.CurrentLayout(), widget.Prompt(), widget.WindowName()
  ], 24))
]
EOF

$(nix-build -E '
    { pythonVersion, pythonPackages, remote }:
    let
      parts = builtins.split ":" remote;
      owner = builtins.elemAt parts 0;
      branch = builtins.elemAt parts 2;
      pkgs = import (fetchTarball {
        url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
      }) {};
      python = pkgs."python${pythonVersion}";
    in
      python.withPackages (p: builtins.map (name: p.${name}) pythonPackages)
  ' \
    --argstr pythonVersion "312" \
    --argstr remote "Gurjaka:bump-qtile-bonsai" \
    --arg pythonPackages '["qtile-bonsai" "qtile"]')/bin/qtile start -b wayland -c "$TMP_FILE"
}
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
