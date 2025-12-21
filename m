From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Sun, 21 Dec 2025 21:37:35 +0000
Message-ID: <440972.c3679543716@nixpkgs.nixlore.dev>
In-Reply-To: <440972@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#issuecomment-3679543716
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Are you still working on this?

Sorry a lot for the delay!

I'm not working on this anymore, as I've found a better solution IMO to tackle this package. For anyone interested, I'm using Lutris with overrides like so:
```
      (lutris.override {
        extraPkgs = pkgs:
        let
          libxml2_13 = pkgs.libxml2.overrideAttrs rec {
            version = "2.13.8";

            src = pkgs.fetchurl {
              url = "mirror://gnome/sources/libxml2/${pkgs.lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
              hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
            };
          };
        in
          [
            # Tibia
            brotli
            nspr        
            nss
            libxkbcommon
            libGL
            libGLU
            libevent
            xorg.libXdamage
            xorg.libxkbfile
            openssl
            libxml2_13
        ];
      })
```

It seems to be working rather well on 25.11.
