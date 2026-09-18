From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: add patchset to fix exploitable memory-safety bugs
Date: Fri, 18 Sep 2026 12:05:42 +0000
Message-ID: <564040.r5247571279@nixpkgs.nixlore.dev>
In-Reply-To: <564040@nixpkgs.nixlore.dev>
References: <564040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564040#pullrequestreview-5247571279
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

all the patches seem reasonable, it's a bit strange them coming from a personal repo and they (as well as the blog post) seem to be LLM authored but fortunately the patches are all very small and verifiable so lgtm.

it might be worth noting in a comment that they should be dropped if/when it's fixed upstream, especially since it seems like that might take a while.

also worth noting that in the post the RCE is achieved by putting the write loop into a standalone harness with some default hardening turned off when compiling:
> cross-compiled for armhf with -fno-stack-protector -fno-pie

and it explicitly says it's not targeting a shipped binary. the crash is still bad and worth addressing but yea not sure how viable RCE is.

this should also probably be backported to stable

Reviewed-by: samiser <samiser@users.noreply.github.com>
