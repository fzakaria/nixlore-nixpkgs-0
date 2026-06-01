From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonplus: 0.5.19 -> 0.5.20
Date: Mon, 01 Jun 2026 05:02:24 +0000
Message-ID: <512281.r4398562991@nixpkgs.nixlore.dev>
In-Reply-To: <512281@nixpkgs.nixlore.dev>
References: <512281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512281#pullrequestreview-4398562991
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

EDIT: Not needed since it can't work without a wrapper anyways.

Can you include this fix for runtime dependencies? I've tested it in myself and it fixes the install for SteamTinkerLaunch for example.
```
  preFixup = ''
    gappsWrapperArgs+=(
      --suffix PATH : ${
        lib.makeBinPath [
          yad
          gawk
          git
          procps # pgrep
          unzip
          wget
          xdotool
          xprop
          xrandr
          tinyxxd # xxd
          xwininfo
        ]
      }
    )
  '';
```

Runtime dependency checks are in source code here: https://github.com/Vysp3r/ProtonPlus/blob/81854b6b05a62354b1bfef412a51ae8f158badc9/src/widgets/runners/steamtinkerlaunch-row.vala#L67-L96
