From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.3.1 -> 4.3.2
Date: Thu, 01 Jan 2026 08:45:57 +0000
Message-ID: <475369.c3703425762@nixpkgs.nixlore.dev>
In-Reply-To: <475369@nixpkgs.nixlore.dev>
References: <475369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475369#issuecomment-3703425762
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provisional fix for nixos-unstable:

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      fish = prev.fish.overrideAttrs (
        finalAttrs: previousAttrs: {
          version = "4.3.2";
          src = previousAttrs.src.override {
            hash = "sha256-/B4U3giKGmU5B/L5HQLS1lU8f7hsfI4aCeOjWcQ1dpA=";
          };
          cargoDeps = final.rustPlatform.fetchCargoVendor {
            inherit (finalAttrs) src patches;
            hash = "sha256-/udRRs/ieLfazVTwM47ElExN40QdAG/OqQXmYurgC1I=";
          };
        }
      );
    })
  ];
}
```
