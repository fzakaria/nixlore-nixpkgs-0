From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Sun, 12 Oct 2025 00:10:38 +0000
Message-ID: <426290.c3393755912@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3393755912
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one thing, we're probably breaking the existing usecase in nixpkgs, `digimend`, without fixing it in this PR.

Thanks for dropping in. I only looked for the `depmod.d` string. I didn't expect that we let build systems install this kind of stuff and actually process it.

> For another, I think it's just _correct_ to respect the upstream `depmod.d` files of packages.

I don't think so. That sounds way too generalized for me. Just because upstream has an opinion on something, that does not mean that this is the correct way to do things.

> If we want to also support a NixOS module-based way to add depmod configs, I think that should be _in addition to_ `etc/depmod.d/`, not _instead of_. Or rather, _implemented_ as a `etc/depmod.d/` provided by a package built by said module.

I'm open to the idea of providing the module-based way in addition instead of as a replacement. Though, then we have to make sure that they are processed in a specific order and the ones from the module are processed last, that they can override others. Otherwise I don't see how it would make sense for the user to configure their own when they are never applied.

> For the record, the issue for #421925 can be resolved currently with simply this:

Thank you. I guess we will just use this for now, but I still would like to continue this discussion.
