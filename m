From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: require big-parallel to fix build
Date: Sun, 12 Jul 2026 19:48:39 +0000
Message-ID: <541088.r4680671519@nixpkgs.nixlore.dev>
In-Reply-To: <541088@nixpkgs.nixlore.dev>
References: <541088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541088#pullrequestreview-4680671519
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR! The idea is right, but the attribute is on the wrong derivation, so as written this won't fix the Hydra failure.

The failing build (https://hydra.nixos.org/build/337387199) is for kicad-base-10.0.4.drv, which is defined in base.nix. The mkDerivation in package.nix that this PR modifies is just the runtime wrapper. Since Nix/Hydra schedule every derivation independently and requiredSystemFeatures does not propagate to dependencies, this change only pins the trivial wrapping step to big-parallel machines, while kicad-base keeps building on the small builders that ran out of disk.

Could you move the requiredSystemFeatures = [ "big-parallel" ] into the mkDerivation in base.nix instead?
