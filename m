From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.14.1 -> 3.15.1
Date: Wed, 09 Dec 2026 14:49:52 +0000
Message-ID: <572832.c7554917435@nixpkgs.nixlore.dev>
In-Reply-To: <572832@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832#issuecomment-7554917435
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the heads-up! Actually, I cannot really execute `nixpkgs-review` here, because it affects too many packages, I don't have the compute resources at the moment.
> 
> Maybe the best course forward is to undraft and merge this, and deal with the fallout later?

if you can rebase onto the master/staging merge base, that should reduce the number of rebuilds so it's much easier. also, for something so big, it may not be possible to test every build, but perhaps you could build the direct dependents to test? at a quick check, `rg -l geos,` returns 26 files which use geos. if you could just test most of those and they build on the master/staging merge base, that's probably good enough.

> Also, does someone know which triggers the bot to add the llm-assisted label? I rarely use llm, and certainly not for that.

sometimes, if you cherry-pick in an llm-assisted commit for testing (e.g. like you did from #595805) or rebase onto a stack that has those commits, it gets included. the bot doesn't auto-remove the llm-assisted label, so once it's there, it needs to be manually removed if it's not correct.
