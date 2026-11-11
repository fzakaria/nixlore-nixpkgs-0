From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 3.3.16 -> 3.3.17
Date: Wed, 11 Nov 2026 18:44:21 +0000
Message-ID: <586830.r5863796922@nixpkgs.nixlore.dev>
In-Reply-To: <586830@nixpkgs.nixlore.dev>
References: <586830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586830#pullrequestreview-5863796922
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The darwin build failure in the github action has something to do with a hash missmatch.

```
error: hash mismatch in fixed-output derivation '/nix/store/dk5jh2z2ywsnx4fqi33yg49nv8p20c8c-etherpad-lite-pnpm-deps.drv':
           specified: sha256-41iZ/oYVPx8BH+Qx0IJotektW2uwd7osDR71QTLbjpQ=
              got:    sha256-flcEc9jN7QDsQIGqmaJHC9GgJhgiTk7xEYH07O0cnJ0=
  error: Cannot build '/nix/store/s1kwmhqx3vy5slgsg7banavp418dx6y0-etherpad-lite-3.3.17.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/3b46m0s1mxmi7fih8a1plhp7y0l7s4z3-etherpad-lite-3.3.17
  1 package failed to build:
  etherpad-lite
```

I'll approve it anyway since it's a security update and it isn't happening for the linux builds. I also don't have hardware to properly check this.

It should be verified that hydra doesn't run into the same failure and if it does the derivation either needs to be adjusted or it marked as linux only, or broken on darwin or the like.

https://hydra.nixos.org/job/nixpkgs/unstable/etherpad-lite.aarch64-darwin

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
