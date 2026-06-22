From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Mon, 22 Jun 2026 14:14:59 +0000
Message-ID: <534062.c4769231188@nixpkgs.nixlore.dev>
In-Reply-To: <534062@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062#issuecomment-4769231188
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to keep this detail the same? I'd assume at least nothing in Nixpkgs relies on this undocumented behaviour.

I personally won't block the idea. Especially if we see zero package rebuilds.

However, I'd feel better if the nixdocs explicitly stated the merge order was undefined. The existing docs do not mention merge order:

> Map each attribute in the given set and merge them into a new attribute set.

If we change it (now or later), it'd need a "backwards incompatibility" release note and maybe a note in the function's nixdoc w.r.t. the old/new behaviour.

Changing it will almost certainly break _someone's_ use-case, even if that's an out-of-tree useage. Or at least cause undefined changes in behaviour. The question is whether or not that is a problem; I'm unclear on whether these kinda undocumented behaviours are considered a "stable API" for out-of-tree users?
