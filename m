From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.26.2 -> 2.27.6
Date: Thu, 24 Jul 2025 20:25:17 +0000
Message-ID: <427804.c3114819745@nixpkgs.nixlore.dev>
In-Reply-To: <427804@nixpkgs.nixlore.dev>
References: <427804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427804#issuecomment-3114819745
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage can you post the Torch build failure?

fwiw I can't reproduce any of the build failures locally.

On an x86_64 linux box, I checked out this commit (`062111491fd43c19efcf7955572454ab24775820`) and ran
`NIXPKGS_ALLOW_UNFREE=1 nix build .#python312Packages.torchWithCuda -L --impure`
and it built fine in ~3.5 hours.

`nix-build -A python312Packages.torchWithCuda --arg config '{ allowUnfree = true; }'`
worked just the same ( was worried about env leaking via impure, seems to not be an issue )

Same goes with `python313Packages.torchWithCuda`. (phew these took all day to build)

`openSplatWithCuda` built fine as well.
