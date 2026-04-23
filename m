From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 17:23:05 +0000
Message-ID: <479368.c4306408597@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4306408597
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we gonna get GTA 6 before hytale-launcher in nixpkgs?

As far as a know/recall, the main blocker is that Hytale does not keep old versions of the launcher available when they release a new one. Because we are also not allowed to redistribute the launcher binary, this means that people with this package installed would not be able to update/install their systems when a new version is released until the update propagates through to their nixpkgs branch. They would be met with a HTML 404 error when nix tries to download the launcher from the hytale site. 

I'm no nixpkgs expert so I'm not sure if there is any way for us to release this package as it stands without frequently breaking people's systems, or allowing runtime downloads (not sure if these are allowed on nixpkgs, or would work considering the nix store is read only). Hytale could update the launcher multiple times in a week and this would leave people unable to update their systems (unless they remove the hytale-launcher package, which is inconvenient). 

So, as far as I see it, the main solutions are:
1. The Hytale devs keep the previous few versions of the launcher available for us to download from their servers, which would give us time to update our package before rebuilds stop working, and/or,
2. The Hytale devs allow slightly older versions of the launcher to run and launch the game i.e. they would allow launchers 2-3 weeks out of date to still launch the game, even in offline only mode would be acceptable to me. As it stands, I believe the launcher breaks when it sees there is an update available and it cannot update itself due to it being in the read-only nix store (someone correct me if I'm wrong) and, 
3. They use a license for the Hytale launcher which allows us to redistribute the unmodified binary. This would allow us to change the licence from `unfree` and be able to cache the build, but would not fix the issue of the launcher breaking when it tries to update itself and fails. 

Options 1 & 2 would both have to be implemented together, or options 2 & 3 together.

Someone let me know if any of this is incorrect, I didn't fancy going back through the 150 comments of this pull so I'm going off my memory, which is often flawed :).
