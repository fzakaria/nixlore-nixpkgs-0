From: "jetcookies" <jetcookies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Thu, 17 Sep 2026 17:19:51 +0000
Message-ID: <554125.c5718468780@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5718468780
X-GitHub-Login: jetcookies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > this issue exists for a month now, why no one makes the backport?
> > > 
> > > 
> > > I'm still new to NixOS and Nix so not me for sure, while I think you could check if there's a issue for updating Nvidia driver as a whole because it's why this issue exists when I used the manually select driver fix method. I later checked Nvidia's site to see if it was the same as the stable release, it was
> > 
> > 
> > nope, this is the main issue for this, and there are no other PRs/issues, this was more of a question to maintainers [@Kiskae](https://github.com/Kiskae) [@edwtjo](https://github.com/edwtjo) one of them replied with the fix (that should be backported), and have not made a PR for a month now... for some reason?
> 
> From curiosity do you know where I can easily find what's the latest default Nvidia driver? Or something like that. It would make it easier to find the Sha256 and all that used to configure which Nvidia driver to use

I don't want to check whether the hash is up to date either, so I've decided to borrow a kernel package from the unstable channel to use. This is a workaround that may cause the following negative effects[[1]](https://discourse.nixos.org/t/mixing-stable-and-unstable-packages-on-flake-based-nixos-system/50351/4):

> It’s unsupported and can lead to confusing errors when going to run programs, due to glibc and graphics driver mismatches.

```nix
nixpkgs.overlays = [
  (final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      inherit (final) config;
      inherit (_prev.stdenv.hostPlatform) system;
    };
  })
];

boot.kernelPackages = pkgs.unstable.linuxPackages_latest;
```

I haven't encountered any issues yet, but I hope a fix for this problem will be backported as soon as possible.
