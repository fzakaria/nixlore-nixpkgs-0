From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: fix build by relaxing glaze dependency
Date: Wed, 05 Aug 2026 03:15:09 +0000
Message-ID: <549253.c5187116010@nixpkgs.nixlore.dev>
In-Reply-To: <549253@nixpkgs.nixlore.dev>
References: <549253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549253#issuecomment-5187116010
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can’t wait for this fix to land on `nixos-unstable`, here’s the overlay version:
```nix
config.nixpkgs.overlays = [

    # REVIEW: drop once
    # https://github.com/NixOS/nixpkgs/pull/549253
    # lands on nixos-unstable
    (final: prev: {
        hyprland = prev.hyprland.overrideAttrs (oldAttrs: {
        postPatch = ''
            # Relax glaze dependency
            # FIXME: this shouldn't be needed once the upstream code will adopt it
            substituteInPlace CMakeLists.txt start/CMakeLists.txt hyprpm/CMakeLists.txt \
              --replace-fail "glaze 7...<8" "glaze"

        ''
        + (oldAttrs.postPatch or "");
        });
    })

];
```
Thanks, @donovanglover!
