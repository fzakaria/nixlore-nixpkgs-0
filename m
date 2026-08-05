From: "kitlith" <kitlith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Wed, 05 Aug 2026 20:46:53 +0000
Message-ID: <473267.c5197151143@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-5197151143
X-GitHub-Login: kitlith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled across this PR recently because I was doing something very similar, except I also wanted to support building x86+x86_64 on arm64. My final multiarch derivation looks a little different from Red-M's, as I use linkFarm instead of symlinkJoin and don't rely on the monado derivation to provide `openxr_monado.${arch}.json`.

however, this does introduce the pain point of needing to pre-pair an arch with a derivation, as it doesn't seem like you can reliably pull the host arch from drvAttrs. The approach in this PR is probably better. (I am fairly new to nix, so I wouldn't be surprised if I am doing things sub-optimally, though.)

my (WIP) multiarch monado package
`./monado-client.nix`, in this context, is my locally vendored version of the monado package, with heavily stripped down buildInputs and most things disabled, but `XRT_FEATURE_CLIENT_WITHOUT_SERVICE` enabled. In the context of this PR, but without the changes to provide `openxr_monado.${arch}.json`, it would instead be using `clientLibOnly` on this package.
```nix
{
  pkgs,
  stdenv,
  linkFarm,
  buildEnv,
  monado,
  # TODO: drop callPackage here?
  foreign_monado ?
    if stdenv.hostPlatform.isx86 then
      [
        { arch = "i686"; drv = pkgs.pkgsi686Linux.callPackage ./monado-client.nix { }; }
      ]
    else
      [
        { arch = "x86_64"; drv = pkgs.pkgsCross.gnu64.callPackage ./monado-client.nix { }; }
        { arch = "i686";   drv = pkgs.pkgsCross.gnu32.callPackage ./monado-client.nix { }; }
      ],
}:
let
  openxr_system_map = {
    x86_64-linux = "x86_64";
    i686-linux = "i686";
    aarch64-linux = "aarch64";
    # snipped for brevity
  };
  foreign_manifests =
    map
      (mnd: {
        name = "share/openxr/1/openxr_monado.${mnd.arch}.json";
        path = "${mnd.drv}/share/openxr/1/openxr_monado.json";
      })
      (
        foreign_monado
        ++ [
          {
            arch = openxr_system_map.${stdenv.hostPlatform.system};
            drv = monado;
          }
        ]
      );
in
buildEnv {
  name = "monado-multi";
  paths = [
    monado
    (linkFarm "monado-foreign-manifests" foreign_manifests)
  ];
}
```
More specifically to this PR, it looks like there is mainly just a couple of disagreements + a little bit of documentation required to get this merge-able? I may be interested in making the necessary changes so that this can make it upstream.
