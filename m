From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Sat, 11 Apr 2026 12:00:52 +0000
Message-ID: <508831.c4229382868@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-4229382868
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this overlay fix it?

```nix
  nixpkgs.overlays = [
    (final: prev: {
      cosmic-settings = prev.cosmic-settings.overrideAttrs (oldAttrs: {
        postPatch = (oldAttrs.postPatch or "") + ''
          substituteInPlace pages/wallpapers/src/lib.rs \
            --replace-fail '.max_depth(3)' '.max_depth(3).follow_links(true)'
        '';
      });
    })
  ];
```

I have an upstream PR open for this, though originally it was just meant to fix the wallpaper list itself. The active wallpaper shows up fine for me using this overlay as well though, so perhaps it's the same issue you're seeing?
