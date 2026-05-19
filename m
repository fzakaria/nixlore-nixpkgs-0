From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Tue, 19 May 2026 05:43:37 +0000
Message-ID: <519655.c4484772436@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4484772436
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, yeah that's a good point. I guess when I said "bug" earlier that was incorrect/too harsh on my part.

The issue is that using global merging in dynaconf doesn't only turn on deep merging for dicts. It also means that lists merge (i.e. they concatenate). This would be very bad for us since things like `enabled_providers`, `included_codecs`, etc. would all get mangled between the imperative ui and the declarative nix. [Here's the docs on merging strategies for reference.](https://www.dynaconf.com/merging/)

The only way I'm seeing to get deep merging on dicts/attr sets while still overriding both lists and scalars is to use the previous `DYNACONF_*` implementation. Essentially, using nix to recurse into the attrset and pick out the leaves, and then overriding them one-by-one.

Luckily I think I've solved the upper/lower case issues, so this is still viable. Should push a solution tomorrow!
