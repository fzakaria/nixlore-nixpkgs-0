From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 20:04:01 +0000
Message-ID: <437208.c3225567273@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225567273
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tbh, I think [#423933](https://github.com/NixOS/nixpkgs/pull/423933) was wrong on master, no matter whether you batch or not. It has more than 4k rebuilds (+ the NixOS tests) and does not seem to be time-sensitive at all. Compare that with [#435344](https://github.com/NixOS/nixpkgs/pull/435344), with which it would be batched together which has... 1k rebuilds. That doesn't make sense to me.
> 
> Imho, [#423933](https://github.com/NixOS/nixpkgs/pull/423933) should have gone to staging. There was nothing critical about it. It's hard to say "500 rebuilds is the rough rule for master, with exceptions for security critical stuff" - and then do 3k more rebuilds at once without security impact.
> 
> One more reason for me, to call that branch kernel-_updates_, because that's what is the goal there. Not everything related to the kernel, only the updates.

All of the rebuilds of the linked PR are just kernel stuff. It is not too uncommon for kernel update PRs to reach that number of rebuilds too: https://github.com/NixOS/nixpkgs/pulls?q=kernel+in%3Atitle+label%3A%2210.rebuild-linux%3A+2501-5000%22.

The rule for `master` is usually 1k+ rebuilds, but that is because PRs to `master` do not happen on a defined regular schedule. There is only one kernel updates PR, it happens once a week, and it does not block meaningful numbers of non‐kernel, non‐test jobs; the amortization is deterministic.

TBH, I don’t think it makes sense to litigate the kernel update workflow here, in the absence of any problems it is causing. The people running it are plenty experienced with `staging`. We only have `staging` because it is *necessary* to avoid the channel update train from breaking down. Ideally, we want to send as little to `staging` as possible.

Of course, if we can show that it is causing a meaningful problem with Hydra load in practice that would be another thing. But at a certain point we are going to end up sending way too many PRs to `staging`, and `staging-next` is going to continue to get longer and more painful, and things will end up even worse. So far, the main issue with kernel/test rebuilds seems to precisely be that stuff doesn’t get batched with them properly, hence the proposal for a branch and CI labelling.
