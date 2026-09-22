From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Tue, 22 Sep 2026 12:56:36 +0000
Message-ID: <565236.c5776911150@nixpkgs.nixlore.dev>
In-Reply-To: <565236@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#issuecomment-5776911150
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I prefer to add it in the module, like xwayland.
> 
> Nope, I _strongly_ prefer that this not be done. A user should be able to provide any `cosmic-comp` like package (even one they made themselves!) and pass it to the module and it should use that package as-is without trying to do anything to it. Also, it can (and if my memory serves me, _has_) introduce(d) latent failures where a package builds on hydra but doesn't with the option that gets set by the module. Finally, it can trigger an expensive recompilation on hardware that's ill-suited for it unexpectedly. I don't know if this is an official rule anywhere, but I see `.override`/`.overrideAttrs` in modules as an anti-pattern.

Might want to make a separate issue to discuss making it a rule or not since it would be nice to standardize the practice.
