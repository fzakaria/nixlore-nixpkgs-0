From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 20 Mar 2026 15:25:27 +0000
Message-ID: <479368.c4099032722@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4099032722
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's possible that'd be a good solution. I don't know if a derivation that fetches the hash can exist tho because that hash changes from time to time and therefore the derivation fetching it would have its own hash change from time to time which would make it non-reproducible again. Or the version of the launcher the hash is calculated from has to be pinned in which case we have the same problem as before again.
> 
> Then again maybe I'm just not deep enough in the inner workings of nix so there might be a way to do that.

It'd have to be impure. The best solution would be to do our best to ensure the package for Hytale launcher is robust enough that we can confidently automate updates when they appear via CI/CD, or have the Hytale devs keep direct URLs to older versions of the launcher still accessible after an update happens. I suppose the best way would be to automate downloading and unpacking the official Flatpak release, then just bumping the hash automatically whenever it changes and making use of the fact that Flatpaks have a standarized structure which should result in updates being smooth but like I mentioned earlier, this is still going to make every Nix build with older versions of Hytale always fail unless we either get a permission to redistribute the launcher binaries in the cache or get the devs to host old launcher builds.
