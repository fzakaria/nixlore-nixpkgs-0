From: "swebra" <swebra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Sat, 25 Jul 2026 20:07:12 +0000
Message-ID: <524488.c5080380776@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-5080380776
X-GitHub-Login: swebra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But gamescope -e -- steam with CAP_SYS_NICE for gamescope enabled still not working

> It still failed to launch inside the /run/wrappers/bin/gamescope. I guess gamescope is not dropping the capabilities like Hyprland.

> There is also the Gamescope leaking CAP_SYS_NICE bug, but that could be fixed in its own PR, and probably first submit the patch to Valve.

Are there any issues/PRs tracking the gamescope side of things?

To clarify, the merge has resolved running `steam` for myself, but when running `steam-gamescope` post-merge the error has just changed from
```
bwrap: setuid use of bubblewrap is not supported in this build
```
to
```
bwrap: Unexpected capabilities but not setuid, old file caps config?
```
like was previously seen with Hyperland's leaking. I assume that's the behavior you were alluding to in the above messages @PedroHLC?
