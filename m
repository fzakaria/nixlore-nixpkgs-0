From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 16:29:05 +0000
Message-ID: <438765.c3285974953@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3285974953
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To summarise: for end users, you can move forward with:
> > ```
> > 1. Override tailscale to disable tests
> > 
> > 
> >   services.tailscale.package = pkgs.tailscale.overrideAttrs { doCheck = false; };
> > 
> > 2. Upgrade to current kernel via rebuild **including reboot**
> > 
> > 3. Remove the override
> > 
> > 4. Rebuild system again
> > ```
> 
> This did not work for me. I installed NixOS last week and ran into this issue with getting Tailscale working so my system is fairly new.
> 
> After doing steps 1-4 I get this error still:
> 
> ```
> ok      tailscale.com/packages/deb      0.011s
> --- FAIL: TestGetList (0.00s)
>     portlist_test.go:19: seek /proc/net/tcp: illegal seek
> --- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
>     portlist_test.go:40: seek /proc/net/tcp: illegal seek
> --- FAIL: TestPoller (0.00s)
>     portlist_test.go:61: seek /proc/net/tcp: illegal seek
> FAIL
> FAIL    tailscale.com/portlist  0.005s
> FAIL
> error: builder for '/nix/store/18r5bq5bx8n79mgpv69mnfjq8w7z05b0-tailscale-1.82.5.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/k21khqi7qgcipac9rd34b23576kmz1rr-system-generators.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/izsyj1aacnpxsg33b2rvmdpghlrg3a8c-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/76wa77n8s2crxzk42p34z85mg5b12i6h-nixos-system-plex-25.05.809451.fe83bbdde2cc.drv' failed to build
> ```

It works.

From my experience, make sure the added line is the only mention of tailscale. Remove an old line which just installs tailscale as it will still run the tests.
