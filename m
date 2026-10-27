From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2026-10-26
Date: Tue, 27 Oct 2026 06:27:58 +0000
Message-ID: <579307.c6435356363@nixpkgs.nixlore.dev>
In-Reply-To: <579307@nixpkgs.nixlore.dev>
References: <579307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579307#issuecomment-6435356363
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > should linux_xanmod_latest be 7.3?
> > [dl.xanmod.org/changelog/7.3/ChangeLog-7.3.0-xanmod1.gz](https://dl.xanmod.org/changelog/7.3/ChangeLog-7.3.0-xanmod1.gz)
> 
> No, that's the [edge](https://sourceforge.net/projects/xanmod/files/releases/edge/) variant, which we don't target. [Main](https://sourceforge.net/projects/xanmod/files/releases/main/) is still at 7.2.

@fxzzi This said, if you want to run and test it, you can make a custom kernel as per [the wiki](https://wiki.nixos.org/wiki/Linux_kernel#Custom_configuration):

```nix
{
  pkgs,
  ...
}:
{
  boot.kernelPackages = pkgs.linux_xanmod_edge-packages;

  nixpkgs.overlays = [
    (final: prev: {
      linux_xanmod_edge =
        let
          version = "7.3.0";
          hash = "sha256-irhcW72eol/uNNEe/mcYX15yJ6gEfLc76/ifbMjU7O4=";
          modDirVersion = "${version}-xanmod1";
        in
        prev.linux_xanmod_latest.override {
          argsOverride = {
            inherit
              version
              modDirVersion
              ;

            src = final.fetchFromGitLab {
              owner = "xanmod";
              repo = "linux";
              rev = modDirVersion;
              inherit hash;
            };
          };
        };

      linux_xanmod_edge-packages = final.linuxPackagesFor final.linux_xanmod_edge;
    })
  ];
}
```

But please note that the edge variant may be unstable, which is part of the reason we're not targeting it here in the first place.
