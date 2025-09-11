From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 14:22:46 +0000
Message-ID: <438765.c3281041188@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3281041188
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarise: for end users, you can move forward with:

1. Override tailscale to disable tests
```nix
      services.tailscale.package = pkgs.tailscale.overrideAttrs { doCheck = false; };
```
2. Upgrade to current kernel via rebuild **including reboot**
3. Remove the override
4. Rebuild system again


> > People already are on broken kernel, and we're not able to disable tailscale test for that very kernel to unblock updates?
> 
> Not everyone is on the broken kernel.

No one claimed that. The point is that at least _some_ users are.

> Kernel regressions that affect critical networking tooling are a big deal. It's much more important to have the issue raised than to silently succeed and now you've deployed a broken tailscale setup and potentially can't connect to the machine to fix it.

This misses the issue completely; the issue is not that users do not want tests to fail.
The core issue is that the tests did not actually save us here.

The tests were run on a working kernel, so even if the upcoming upgrade (of, e.g. kernel + tailscale) will send us to a broken kernel that is incompatible, **there is currently no test that will catch this**. So actually, the networking **will** break silently, if it was going to break at all. The test errors come when trying to escape the broken kernel and get back to a working one. And if the networking is broken, we have to use a side-channel to escape the broken kernel.

To me, this indicates that nothing was fixed here process-wise.
