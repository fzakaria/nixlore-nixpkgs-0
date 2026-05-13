From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages{,_latest}: drop and throw
Date: Wed, 13 May 2026 19:26:36 +0000
Message-ID: <496365.c4444536774@nixpkgs.nixlore.dev>
In-Reply-To: <496365@nixpkgs.nixlore.dev>
References: <496365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496365#issuecomment-4444536774
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I understand the situation of node modules i have to admit that I am not very happy how sudden it seems nodePackages was removed.
> 
> There was not prior warning or announcement that I remember seeing.
> 
> People and companies still reference them today and will be pretty annoyed when they update to the next release and notice that without warning or prior communication - (apologies if I am wrong) - their configuration now aborts during evaluation.
> 
> They didn't have time to help on migration for packages that might have been important for them. Let's hope everything they need is available in the top-level packages. Usually I remember our policy was to introduce a warning before removal so people have time to migrate.

I think in general the nodePackages removal was handled in a way consistant with nixpkgs' standards. The documentation has warned for a while about nodePackages being soft-deprecated while we worked on removing things. Everything that has been removed permanently has had a `throw` added so that people do get warnings, and anything that didn't we explicitly aliased so that people did not have breakages. 

We've added in the release notes that nodePackages has been dropped, so I reasonably assume that anyone upgrading who is not using an unstable branch will have seen that change happening. The tracking issue for nodePackages repackaging was also open for nearly 3 years as it was being cleaned up, so I disagree that there's been no "time to help on migration". If they would like to repackage anything that was removed, they are welcome to do so, provided it follows nixpkgs' guidelines. 

As the person responsible for spearheading this effort for the past several years, I think everything was done in a correct way for nixpkgs, but if you disagree about the way this was handled, I encourage you to bring it up as a policy issue on discourse or with the nixpkgs core team, as I did not see an explicit policy detailing any sort of required deprecation timeline in the contributor guidelines. If I did miss it, then that is on me.
