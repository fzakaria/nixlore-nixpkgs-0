From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add a `slim` passthru helper
Date: Thu, 02 Apr 2026 21:49:36 +0000
Message-ID: <503326.c4180675560@nixpkgs.nixlore.dev>
In-Reply-To: <503326@nixpkgs.nixlore.dev>
References: <503326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503326#issuecomment-4180675560
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > would have to somehow make sure the `nixpkgs` is overridden with that change, which I'm not sure is easy(/possible?) to do.
> 
> That's certainly possible, see https://nixos.wiki/wiki/Overlays#In_a_Nix_flake

In my case I have this though:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    dream2nix = {
      url = "github:nix-community/dream2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
```

... and dream2nix uses `nodejs.src` somewhere deep.
