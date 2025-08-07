From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: add runtime dependency: `gitMinimal`
Date: Thu, 07 Aug 2025 18:17:07 +0000
Message-ID: <431805.c3165260863@nixpkgs.nixlore.dev>
In-Reply-To: <431805@nixpkgs.nixlore.dev>
References: <431805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431805#issuecomment-3165260863
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running `nh` as it is packaged, with empty-ish PATH:
```console
$ PATH= /run/current-system/sw/bin/nix shell nixpkgs#nix -c /run/current-system/sw/bin/nh os build .
> Building NixOS configuration
Finished at 21:16:04 after 24s
> Comparing changes
<<< /run/current-system
>>> result
No version or selection state changes.
Closure size: 2685 -> 2685 (0 paths added, 0 paths removed, delta +0, disk usage +0B).

$ PATH= /run/current-system/sw/bin/nix shell nixpkgs#nix -c /run/current-system/sw/bin/printenv PATH
/nix/store/dxwchz081p5cg3vpchilpa88af8ck49w-nix-2.28.4-man/bin:/nix/store/k2p81mk7j5fcl8df61hb1mlwm88jbcg9-nix-2.28.4/bin
```
Other than the wrapped Nom and Nvd, only Nix is required to be on path.

upd: Same applies for "unknown" flakes (like Nixpkgs clone, which I never run flake commands on; the examples above were executed in my config clone, which is small by itself and has already been copied to the store multiple times)
