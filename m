From: "szaffarano" <szaffarano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: Kernel panic
Date: Fri, 13 Nov 2026 22:39:45 +0000
Message-ID: <587387.c6866700878@nixpkgs.nixlore.dev>
In-Reply-To: <587387@nixpkgs.nixlore.dev>
References: <587387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587387#issuecomment-6866700878
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, I had the same panic with `7.3.4-zen1` and the following overlay fixed it

```nix
  linux-zen-small = final: prev: let
    pkgsSmall = import inputs.nixpkgs-small {
      inherit (final.stdenv.hostPlatform) system;
    };
  in {
    linuxKernel =
      prev.linuxKernel
      // {
        packages =
          prev.linuxKernel.packages
          // {
            inherit (pkgsSmall.linuxKernel.packages) linux_zen;
          };
      };
  };
```

where

```nix
inputs = {
   ...
   nixpkgs-small.url = "github:nixos/nixpkgs/nixos-unstable-small";
   ...
}
```
