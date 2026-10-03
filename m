From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] katex: 0.16.27 -> 0.18.11
Date: Sat, 03 Oct 2026 05:04:11 +0000
Message-ID: <569533.r5399098597@nixpkgs.nixlore.dev>
In-Reply-To: <569533@nixpkgs.nixlore.dev>
References: <569533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569533#pullrequestreview-5399098597
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine. big update that ostensibly has breaking changes is slightly uncomfy, but from what i can tell, this is not something we can trivially patch. the actual diff itself is easy to backport, but there's a bunch of code around it that has changes to its handling of `Object`/prototypes/`this` and i don't think we can confidently say similar prototype pollution vulnerabilities are all fixed by this one commit. this unfortunately seems like the easiest way to fix these vulnerabilities. 0.18 breaking changes look scarier than those of 0.17 for custom styling, but considering that the security properties here are messy, this backport seems reasonable.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
