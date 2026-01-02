From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu-x: fix build
Date: Fri, 02 Jan 2026 17:05:20 +0000
Message-ID: <475867.c3705805523@nixpkgs.nixlore.dev>
In-Reply-To: <475867@nixpkgs.nixlore.dev>
References: <475867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475867#issuecomment-3705805523
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To temporarily get nixos-rebuild working again until this merge trickles into nixos-unstable, this overlay can be applied to `/etc/nixos/configuration.nix`

```nix
  nixpkgs.overlays = [ # MARK: Overlays to Fix Packages
	    (final: prev: { # FIXME: Remove once landed in nixos-unstable - https://nixpk.gs/pr-tracker.html?pr=475867
	      cpu-x = prev.callPackage (prev.fetchFromGitHub {
	        owner = "NixOS";
	        repo = "nixpkgs";
	        rev = "d3e663a4a7d8c2f527fc2b9f0392031032973689";
	        sha256 = "sha256-IQE+P9f5v3bHsWYFuo8HzwQfloqebjS8tFUrjOmMcR4=";
	      } + "/pkgs/by-name/cp/cpu-x/package.nix") {};
	    })
     # ...
    ]
 ```
