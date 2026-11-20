From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Fri, 20 Nov 2026 23:33:39 +0000
Message-ID: <589629.c7053252635@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7053252635
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're building this change locally here's an overlay to shorten the `aotriton` build:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      rocmPackages = prev.rocmPackages.overrideScope (
        rfinal: rprev: {
          aotriton =
            assert rprev.aotriton.version == "0.12b";
            rprev.aotriton.override {
              gpuTargets = [ "gfx1100" ]; # CHANGEME: should match the card(s) on the system you're building for
            };
        }
      );
    })
  ];
```

Keep this only while `aotriton` isn't in `cache.nixos.org` or you'll be building every you switch.
