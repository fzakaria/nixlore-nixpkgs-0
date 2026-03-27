From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap GHC from source
Date: Fri, 27 Mar 2026 05:05:29 +0000
Message-ID: <503150.c4140234531@nixpkgs.nixlore.dev>
In-Reply-To: <503150@nixpkgs.nixlore.dev>
References: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150#issuecomment-4140234531
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Howdy! Just saw this issue, and figured I'd add some info. I've actually looked quite a lot into bootstrapping GHC, and as you've mentioned, the situation isn't great. There is https://github.com/augustss/MicroHs microhs available, and it's packaged in nixpkgs, but I'm unsure what version of GHC we'd be able to compile with it. The good thing is once we have one GHC, it should be fairly(afaik) easy to bootstrap from there, going through every other major release(for instance, 9.6 requires either 9.4 or 9.2 to build, which we could then use to build 9.10, and go forward or backwards from there as necessary) as that's the policy outlined on the GHC build tools page(https://gitlab.haskell.org/ghc/ghc/-/wikis/building/preparation/tools). Doing a bit of calculation, the max length bootstrap chain from 4.2 there, going by major versions, would be 17 steps. Obviously that's a lot, and ideally we'd be able to use microhs, hugs or similar to start from an earlier point, thereby skipping many of those earlier steps. 

Hope any of this info is useful, it's been bouncing around in my head for a while, but I'm not familiar with the haskell ecosystem or its build infra in nixpkgs so i've frankly been at a loss for where i'd start doing this.
