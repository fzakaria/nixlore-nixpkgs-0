From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eb-garamond: switch to installFonts
Date: Tue, 03 Mar 2026 17:52:51 +0000
Message-ID: <496174.c3992651993@nixpkgs.nixlore.dev>
In-Reply-To: <496174@nixpkgs.nixlore.dev>
References: <496174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496174#issuecomment-3992651993
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol We can remove the `installPhase` when the project does not have a Makefile, because it will then skip the `make install` invocation:
```
dummy> no Makefile or custom checkPhase, doing nothing
dummy> Running phase: installPhase
dummy> no Makefile or custom installPhase, doing nothing
```

## 

I'm not a fan of having the explicit empty `installPhase`, but i am not sure we can do better until Make invocation is made a hook and then removed from `stdenv`. We could maybe do `rm Makefile` in a `postPatch`, but is that better or worse than the proposed solution?
