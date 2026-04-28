From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 28 Apr 2026 22:50:52 +0000
Message-ID: <479368.c4339646905@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4339646905
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes downloading the launcher at runtime is a solution that has technical dept. But I would still argue that a working solution with technical dept is better than a perfect solution that doesn't work.

This isn't a working solution though. I'm not sure how no-one else seems to see this. 
Once merged this package is only going to work for 3-4 days before breaking. I just don't see how this is sustainable. 

It is not suitable for merging in this state. 


> Yes but that's a hassle and also another flake input. People who just moved to nixos don't want to have to figure out how to add another channel to their config or migrate to a flake right away just to play a game. 

Quite frankly, people who have just moved to NixOS are not going to be able to use this package either. I'd argue that it's more of a hassle to have to figure out how to manually override the package version and compute the hash than it is to just see "there isn't a hytale-launcher package for NixOS. Guess I'll have to use the flatpak". 


> For steam the same thing was done to remove friction. I'd argue the devices that run steam or hytale won:'t be the devices that need 100% reproducibility.

The main, and crucial, difference with Steam is that they keep older versions of the .deb available on their servers for quite a while after they update, allowing us to download an outdated version from them if needed. Steam is also redistributable, meaning we can cache the built derivation on Hydra and not have to worry about losing the upstream source.
Hytale does neither of these, meaning this package build would 404 within a matter of days of being merged. It's not even an issue of reproducibility at this point, the package will simply be broken. 


I'm sorry to just keep harping on about the same point but any hytale-launcher package is just going to be broken for the time being, until upstream allow redistribution or maintain older launcher versions on their servers.
