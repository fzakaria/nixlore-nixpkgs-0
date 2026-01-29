From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-video-amdgpu: fix 'undefined symbol: glamor_egl_init_textured_pixmap'
Date: Thu, 29 Jan 2026 12:58:08 +0000
Message-ID: <484928.c3817533355@nixpkgs.nixlore.dev>
In-Reply-To: <484928@nixpkgs.nixlore.dev>
References: <484928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484928#issuecomment-3817533355
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    pr290485.url = "github:nixos/nixpkgs/pull/290485/head";
  };

  outputs =
    {
      self,
      nixpkgs,
      pr484928,
      ...
    }@inputs:
    let
      sharedOverlays = [
        (final: prev: { inherit (pr484928.legacyPackages.${final.system}) xf86-video-amdgpu; })
      ];
    in
    fup.lib.mkFlake {
      inherit
        self
        inputs
        sharedOverlays;
    };
}

```

tysm 💜 , it works perfectly.
