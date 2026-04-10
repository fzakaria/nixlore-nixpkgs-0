From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Fri, 10 Apr 2026 13:54:35 +0000
Message-ID: <439323.c4224238665@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-4224238665
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only major version that could be dropped according to the policy would still be 9.4. The 9.6+ TH problem is solved now, but I guess we'll still want to keep 9.4 for cross-compiling reasons.

Yes. As things stand I think 9.6 should be the next major version we remove (wasn't a very good version anyways), though our old friend Elm depends on that at the moment unfortunately.

I am not aware of any problems with 9.10.3 since we've discussed it last. https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3403658733 is probably not reason enough to keep it around on the stable branch.

9.12 is really in a sad state, but 9.12.3 is seems very usable since we've patched the miscompilation. 9.12.4 can't really compile profiling objects without crashing which is very unfortunate for us. It's apparently not a given that there will be a 9.12.5 and a fix for the profiling crashes is still pending for master last I checked. I'm unsure whether backporting that when it materializes or reverting stuff from the 9.12 branch will be the best course of action.
