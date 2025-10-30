From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 16:50:33 +0000
Message-ID: <456928.c3469014478@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3469014478
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it fail to build or does it fail to evaluate?

I'm currently running a build without issue for Blender:

```console
$ cat ~/.config/nixpkgs/config-sm89-allowUnfreePredicate.nix
{pkgs}: {
  allowUnfreePredicate = pkgs._cuda.lib.allowUnfreeCudaPredicate;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
  cudaSupport = true;
}

$ NIXPKGS_CONFIG=~/.config/nixpkgs/config-sm89-allowUnfreePredicate.nix nix build --impure -L .#blender
```

EDIT: Blender built successfully. The issue with davinci-resolve is one of packaging: I see that many of its dependencies are for `i686-linux`. In particular, `onetbb` is also built for `i686-linux`. Tracing it, I believe `app-image.run` is the culprit:

```console
$ nix why-depends --derivation /nix/store/p0rn9q87nbvznl51ccq074wkjg1r19rf-davinci-resolve-20.2.2.drv /nix/store/cyw2n76nibvnd9wr7k85ryg8qrr7yd1j-onetbb-2022.2.0.drv
/nix/store/p0rn9q87nbvznl51ccq074wkjg1r19rf-davinci-resolve-20.2.2.drv
└───/nix/store/chf7vyjh7qv2h935crhw5rykjsyz418p-davinci-resolve-20.2.2.drv
    └───/nix/store/j854sa3gksvwsnhimh0cdyp4w3jbnlxx-appimage-run.drv
        └───/nix/store/1fdbq84p0hknab8n12lp7l3wrbr0ihx7-appimage-run-init.drv
            └───/nix/store/p57ygpbhlc7rmwxfjy98mdm02jbfmvmp-appimage-run-fhs.drv
                └───/nix/store/ib67f0q2cvx26iivdzlkx0g4ax0l0haa-appimage-run-usr-multi.drv
                    └───/nix/store/cyw2n76nibvnd9wr7k85ryg8qrr7yd1j-onetbb-2022.2.0.drv
```
