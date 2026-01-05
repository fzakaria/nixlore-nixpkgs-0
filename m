From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: add overridable global RUSTFLAGS
Date: Mon, 05 Jan 2026 04:07:21 +0000
Message-ID: <443299.c3708870460@nixpkgs.nixlore.dev>
In-Reply-To: <443299@nixpkgs.nixlore.dev>
References: <443299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443299#issuecomment-3708870460
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be better (hopefully passes CI). In any case, it handles the merge conflicts.

I tested it briefly with:

```
 nix-build --expr '
     let
       pkgs = import /home/jrestivo/dev/nixpkgs {
         overlays = [
           (final: prev: {
             rustPlatform = prev.rustPlatform.overrideScope (rfinal: rprev: {
               GLOBAL_RUSTFLAGS = "-C target-cpu=znver3";
             });
           })
         ];
       };
     in
     pkgs.tdf'
```

and confirmed with elfx86exts that the vector instructions were getting added. I will ping once I put my machine through a world update with lots of rust packages using this overlay.
