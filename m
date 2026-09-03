From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: assimp (on zen5)
Date: Thu, 03 Sep 2026 01:50:35 +0000
Message-ID: <440270.c5519093882@nixpkgs.nixlore.dev>
In-Reply-To: <440270@nixpkgs.nixlore.dev>
References: <440270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440270#issuecomment-5519093882
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `-ffp-contract=on` as suggested by https://github.com/assimp/assimp/issues/6342#issuecomment-3720846757 and the build works on my machine:
```nix
{
  nixpkgs.overlays = [
    (_self: super: {
      assimp = super.assimp.overrideAttrs (oldAttrs: {
        cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
          (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffp-contract=on")
        ];
      });
    })
  ];
}
```
