From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] opentofu,terraform: test overriding
Date: Wed, 25 Nov 2026 12:31:40 +0000
Message-ID: <583948.c7162495093@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948#issuecomment-7162495093
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why write new tests on master

- I always try to put coverage improvements before refactors and feature work.
- On master they actually pass

> If you merge this now I'll need fix the conflicts in the other PR.

True, and fix the bug. The latter is the hard part, not the conflict resolution.

> cherry pick it here and fix the conflicts yourself.

I gave that a shot just now.

It's a non-trivial refactor (had to be, because it broke something), so I started by just adding `finalAttrs:` and incorporating your changes from there.
Then I've tried to apply your other changes. They're not super easy to tease out because of the formatting changes, so I figured I'd wire the fixpoint through the let bindings by adding arguments first. Those would produce a clean diff, which I could then follow up with refactor steps that do reindent.
That's when it struck me that I'm not even sure what you're trying to achieve beyond the basic `finalAttrs:` refactor, so I pushed my changes.
That's when I found out the `finalAttrs:` part is already on master. (https://github.com/NixOS/nixpkgs/pull/583948#event-37249979628)
I've pushed the rebase anyway, without any conflicts or changes.

What is your goal for the refactor?
