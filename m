From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Tue, 08 Sep 2026 22:14:35 +0000
Message-ID: <561336.c5592590737@nixpkgs.nixlore.dev>
In-Reply-To: <561336@nixpkgs.nixlore.dev>
References: <561336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336#issuecomment-5592590737
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm Hi, thanks for the quick reply!

My change is only necessary for people who use the `overrideScope` mechanism, if you don't override the scope you wouldn't notice this problem.

`overrideScope` is added by `makeScope` in nixpkgs. The idea is that the new "scope" has its own fix point. In this case, that means a derivation in `coqPackages` can refer other derivations in `coqPackages` and adapt itself. Derivations in a given `coqPackages` all depend on the same `coq` derivation, for example. This is different from a plain `rec` because when you `overrideScope` a derivation `d`, anything that accesses `d` via the scope's fix point (the argument `self`) will also points to `d`.

Take `coqPackages` for example, using `overrideCoq` to change the `coq` derivation will change the `coq` used by dependents in the scope, because `callPackage` is `self.callPackage` (line 30), which uses `self.coq`. Following this reasoning, you can see why in `withPackages` we should refer to the `coq` of the scope's fix point, not the one it's originally called with.  

I think I'm one of the few that push nixpkgs's composibility to this limit :sweat_smile:
