From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: skip tests on incompatible kernel versions
Date: Fri, 12 Sep 2025 22:37:47 +0000
Message-ID: <442489.c3287017254@nixpkgs.nixlore.dev>
In-Reply-To: <442489@nixpkgs.nixlore.dev>
References: <442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442489#issuecomment-3287017254
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reiterate, the current workaround is below, which seems a bit redundant.

> 1. Override tailscale to disable tests
> ```nix
>       services.tailscale.package = pkgs.tailscale.overrideAttrs { doCheck = false; };
> ```
> 2. Upgrade to current kernel via rebuild **including reboot**
> 3. Remove the override
> 4. Rebuild system again

This overridden `checkPhase` can be removed once the tests are somehow accounted for upstream?
