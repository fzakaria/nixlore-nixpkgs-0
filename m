From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution: Backup failed because of tar dependancy
Date: Wed, 03 Dec 2025 17:25:22 +0000
Message-ID: <465392.c3607967020@nixpkgs.nixlore.dev>
In-Reply-To: <465392@nixpkgs.nixlore.dev>
References: <465392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465392#issuecomment-3607967020
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have use the latest version of evolution to test (from `pkgs-unstable`) and the problem is still here.
>
> For now I use flatpak version.
>
> [@inthesquarehole](https://github.com/inthesquarehole) when I follow the guid provided by [@Artturin](https://github.com/Artturin) the CLI ask me something like github cli tools...

I tried launching evolution without enabling the service and saw this

https://github.com/user-attachments/assets/97ec055f-0c03-48e7-b475-b61751954670

which leads me to believe the systemd service has to be running the binary wrapped with tar

Please try this
```nix
nixpkgs.overlays =
  let
    owner = "NixOS";
    rev = "2d293cbfa5a7";
    pkgsReview = pkgs.fetchzip {
      url = "https://github.com/${owner}/nixpkgs/archive/${rev}.tar.gz";
      # Change to 52 zeroes when the archive needs to be redownloaded
      sha256 = "sha256-pp3uT4hHijIC8JUK5MEqeAWmParJrgBVzHLNfJDZxg4=";
    };
  in
  [
    (self: super: {
      review = import pkgsReview {
        overlays = [ ];
        config = super.config;
      };
      evolution = self.review.evolution;
    })
  ];
programs.evolution.enable = true;
```
