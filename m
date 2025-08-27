From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable
Date: Wed, 27 Aug 2025 11:37:46 +0000
Message-ID: <437429.c3227846400@nixpkgs.nixlore.dev>
In-Reply-To: <437429@nixpkgs.nixlore.dev>
References: <437429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437429#issuecomment-3227846400
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed by #436257 


Work around until the PR makes it through the channels
```nix
   # Add to overlays
    osm-gps-map = prev.osm-gps-map.overrideAttrs (o:
      nativeBuildInputs = (o.nativeBuildInputs or []) ++ [final.autoreconfHook final.gtk-doc];
    });
```
