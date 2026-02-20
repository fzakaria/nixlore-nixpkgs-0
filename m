From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 20 Feb 2026 21:06:54 +0000
Message-ID: <479368.c3937160794@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3937160794
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you auth inside of the launcher and this package would repackage the flatpak version without the binary being redistributed by the NixOS cache, and instead it's just instructions for end user's PC to do the job themselves, then it does not count as redistribution and seems like they don't have much against it from what I'm reading. I haven't read through this package's code yet but from what I'm aware this is an option if the package is marked as proprietary. 

This package will need to have `meta.license = licenses.unfree;` if there's no upstream license which I don't think there is as far as I can see.
This does come with the downside of users having to allow unfree packages to be installed and locally building the derivation, but it's the only option when an upstream license isn't supplied. 

See [nixpkgs/pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes):

> meta.license must be set and match the upstream license.
If there is no upstream license, meta.license should default to lib.licenses.unfree.
If in doubt, try to contact the upstream developers for clarification.

---

> Probably a good idea to patch in a pop-up for users stating that the nixpkgs package for the launcher is unofficial and Hytale devs won't help with issues caused by it, which could be disabled by hand or similar. The Bottles package does just that, tho I think the logic was written by the original devs rather than maintainers, can be disabled via an edit to the config though.

I'm not sure the popup is possible in nixpkgs at the moment. At most there could be a command line warning when building the package but AFAIK that's not usually done. Like you say that's been implemented directly by the Bottles dev as they didn't want 3rd part repackaging.  



> The only real issue would arise if they push updates to the Flatpak of the launcher and don't allow for downloading the old versions, since then the hash wouldn't match anymore and people couldn't install the Nix package.

This would only be an issue if they delete the previous version of the launcher shortly after releasing a new version before we have time to update nixpkgs. That seems unlikely imo. The only time I can see this happening is during the current phase of rapid development, and they don't seem to be doing that.
