From: "ethernet-gravy" <ethernet-gravy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: AMD RDNA3 fails to load driver, falls back to software renderer (swrast)
Date: Fri, 03 Jul 2026 02:31:07 +0000
Message-ID: <538006.c4872072823@nixpkgs.nixlore.dev>
In-Reply-To: <538006@nixpkgs.nixlore.dev>
References: <538006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538006#issuecomment-4872072823
X-GitHub-Login: ethernet-gravy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this helps:
```
❯ nix-store --query --requisites $(which glxinfo) | grep mesa
/nix/store/wq42x6sf3mqxbx641bwh8msmhh5g8bsn-mesa-libgbm-26.0.3
/nix/store/4za21zmndkcwj0x2dznadb34fbp1skhw-mesa-demos-9.0.0

❯ nix-store --query --requisites $(which eglinfo) | grep mes
/nix/store/wq42x6sf3mqxbx641bwh8msmhh5g8bsn-mesa-libgbm-26.0.3
/nix/store/4za21zmndkcwj0x2dznadb34fbp1skhw-mesa-demos-9.0.0
```
shouldn't it be 26.1.3 as that's the installed mesa version?

Also, I have hardlinking enabled (nix store optimization)
