From: "sparky3387" <sparky3387@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayqt (indirect qtgreet)
Date: Mon, 05 Jan 2026 11:23:27 +0000
Message-ID: <455827.c3710028452@nixpkgs.nixlore.dev>
In-Reply-To: <455827@nixpkgs.nixlore.dev>
References: <455827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455827#issuecomment-3710028452
X-GitHub-Login: sparky3387
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wanting to use qtgreet now, add this to you modules block
```
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
({ config, pkgs, ... }: {
          nixpkgs.overlays = [
            (final: prev: {
              qtgreet = (prev.qtgreet.override {
                kdePackages = prev.kdePackages.overrideScope (kdeFinal: kdePrev: {
                  wayqt = kdePrev.wayqt.overrideAttrs (oldAttrs: {
                    pname = "wayqt-fixed";
                    version = "0.3.0-unstable-2026-01-05";
                    src = final.fetchFromGitLab {
                      owner = "desktop-frameworks";
                      repo = "wayqt";
                      rev = "2750cd93a3110bff6345f9e2a1a3090a3e3f7203";
                      hash = "sha256-WGIZ3OgeGkQWEzc/m0/Moo9Qgr3vg4dFfQhba2vx0do=";
                    };
                    patches = []; 
                  });
                });
              }).overrideAttrs (oldAttrs: {
                # You need this otherwise you get "DSO missing"
                NIX_LDFLAGS = "${oldAttrs.NIX_LDFLAGS or ""} -lwayqt-utils-qt6";
              });
            })
          ];
        })
...and the rest of the block
