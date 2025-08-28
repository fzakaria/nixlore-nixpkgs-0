From: "soup6020" <soup6020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarch: vulkan video backend broken under wayland
Date: Thu, 28 Aug 2025 20:59:31 +0000
Message-ID: <437261.c3234920407@nixpkgs.nixlore.dev>
In-Reply-To: <437261@nixpkgs.nixlore.dev>
References: <437261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437261#issuecomment-3234920407
X-GitHub-Login: soup6020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I did this locally and it works. Issue seems to be completely resolved with this source patch included.
```nix
  nixpkgs.overlays = [
    (final: prev: {
      retroarch-bare = prev.retroarch-bare.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (final.fetchpatch {
            url = "https://github.com/libretro/RetroArch/commit/2bc0a25e6f5cf2b67b183792886e24c2ec5d448e.patch";
            sha256 = "sha256-gkpBql5w/xUpddv/6sePb5kZ5gy9huStDthmvoz6Qbk=";
          })
        ];
      });
    })
  ];
```
Is this the right way to approach this problem? I can try to open a pull request if it's okay to just fetch a patch this way.
