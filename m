From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swt
Date: Wed, 31 Dec 2025 12:24:00 +0000
Message-ID: <459322.c3702108577@nixpkgs.nixlore.dev>
In-Reply-To: <459322@nixpkgs.nixlore.dev>
References: <459322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459322#issuecomment-3702108577
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you could add a overlay to disable Werror
> 
> [@mio-19](https://github.com/mio-19) Can you please give an explanation on how to put that in `configuration.nix`?

as a workaround for flake based configuration

```
    nixpkgs-pin.url = "github:NixOS/nixpkgs/c0b0e0fddf73fd517c3471e546c0df87a42d53f4"; # the commit from nixos-unstable before gcc15
```

```
  pkgs-pin = import inputs.nixpkgs-pin {
    config = config.nixpkgs.config;
    system = pkgs.stdenv.hostPlatform.system;
    overlays = [
    ];
  };
```

```
pkgs-pin.swt.overrideAttrs (old: {
NIX_CFLAGS_COMPILE =  "-Wno-error";
```
