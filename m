From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Sun, 08 Mar 2026 13:55:03 +0000
Message-ID: <480215.c4019096024@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-4019096024
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `connman` package from the `nixos-unstable` channel fixes it for me

Both channels have the same version, even the `package.nix` file is unchanged

https://github.com/NixOS/nixpkgs/blob/71caefce12ba78d84fe618cf61644dce01cf3a96/pkgs/by-name/co/connman/package.nix#L75

And building the package with the unstable `readline` patches also works:

```nix
  services.connman.package = pkgs.connman.override {
    readline = pkgs.readline.overrideAttrs {
      upstreamPatches = pkgs.unstable.readline.upstreamPatches;
    };
  };
```

I wonder if it would be ok to backport #471262 to the `nixos-25.11` branch?
