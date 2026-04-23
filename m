From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Thu, 23 Apr 2026 22:10:07 +0000
Message-ID: <479368.c4308607024@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4308607024
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the runtime method kind of working but not sure how it would accepted by committers as it's kind of against the point of nixpkgs. Its effectively what we already have. 

The current PR copies the latest version to `$HOME/.local/share/Hytale/bin` which puts it into an FHS env where it can auto update itself like it wants to.

I think the current method is functionally fine, if I'm understanding correctly all you need to do when the package is broken is go to [https://launcher.hytale.com/version/release/launcher.json](https://launcher.hytale.com/version/release/launcher.json) copy the version and the hash and put this in your config:

```nix
hytale-launcher.overrides = { 
  version = 2026-04-23-xyz; 
  hytaleHashes.x86_64-linux = "sha256-abc..."; 
};
```

The main issue is that the package will break like every 3-4 days so you would constantly need to update this manually unless you created your own local bash script which mirrors the update script here. We can see this from [JPyke3's flake](https://github.com/JPyke3/hytale-launcher-nix/commits/main/) which implements a very similar solution to what we already have except it checks for an update **every hour** to ensure the flake still works whenever someone tries to use it.

I think so long as the package description clearly states that the user will more than likely need to use the above snippet to get an initial install, it may be acceptable. Or a link to the nixpkgs wiki where this is explained more in-depth would be better.  

> That being said, this has absolutely turned into bikeshedding at this point. I still stand by the fact that a runtime download makes sense: If you have an outdated launcher version, it will/might not let you play either way. So that helps you exactly not at all with rolling back

It would be bikeshedding if we were talking about a trivial issue, we're not. We're talking about merging a package that would be functionally broken 90% of the time and require manual overrides to work :)
