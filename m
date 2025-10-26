From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] various: lib usage improvements - prefer `elem` over `any` for list inclusion conditions
Date: Sun, 26 Oct 2025 12:57:25 +0000
Message-ID: <455789.c3448495755@nixpkgs.nixlore.dev>
In-Reply-To: <455789@nixpkgs.nixlore.dev>
References: <455789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455789#issuecomment-3448495755
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would reject this as a nit if it was requested on a PR.

Yes, and I try to avoid commenting on these in PR reviews to avoid churn. But I would not mind a treewide to collect those things up later. The intention for this was to be that treewide.

> This change, and some of the others in the linked tracking ticket, are personal taste not meaningful improvements. I don’t even agree with your preference in all cases!

With the exception of the `lib.const` PR, all of these do improve performance in some way, if only ever so slightly. All PRs combined, the stats report `0.3%` less primops, `0.1%` more avoided funcs and `0.08%` less function lookups. It's not a large improvement by any means, but it's not nothing either with how many times nixpkgs is evalled by how many people and pipelines every day. The change also shouldn't actually affect anything.

Could you point out which changes you disagree with?

> This doesn’t move any needles and I’m not sure why we’re attempting to do a one time standardization.

I have little to no experience with formatting and linting tools, but I was hoping that by doing this once, it would at least have some effect when people copy paste things around from modules and packages. Several of the patterns showed up multiple times, where it was very likely copied.
