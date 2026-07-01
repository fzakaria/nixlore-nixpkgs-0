From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:53:56 +0000
Message-ID: <536700.c4859100873@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4859100873
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you really want to ignore Sage tests, then adding something like

```
  nixpkgs.overlays = [ (self: super: { sage = super.sage.override { requireSageTests = false; }; }) ];
```

to your home-manager config (or the equivalent overlay to your main config, if you're on NixOS) should do it. But I should also add a mea culpa here: The test I'm tweaking in #537530 is probably the one causing all the flakiness for a while, and I should've disabled it a long time ago!

I recommend removing the overlay once #537530 reaches nixos-unstable (add it back again if my claim doesn't hold), since tests shouldn't fail so often and you may be exposed to silent breakage if you use a Sage version with failing tests.
