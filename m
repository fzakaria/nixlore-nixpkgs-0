From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add a `slim` passthru helper
Date: Wed, 25 Mar 2026 11:07:45 +0000
Message-ID: <503326.r4005822894@nixpkgs.nixlore.dev>
In-Reply-To: <503326@nixpkgs.nixlore.dev>
References: <503326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503326#pullrequestreview-4005822894
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really prefer the solution from #501357, for two reasons: first of all, referring to `nodejs.src` just makes conceptually more sense than `nodejs.slim.src`: the intent is to get the sources of `nodejs`, that fact that they "can be found via slim" is an implementation detail that seems strange to expose. Secondly, perhaps less convincing, while this solution makes it easier to deal with the breaking change in https://github.com/NixOS/nixpkgs/pull/481461, #501357 un-breaks it without needing downstream code changes, which seems neater - and is especially convenient when the downstream codebase is still on a pre-#501357 version but you'd like to use it with a newer nixpkgs (I ran into this in such a situation, with dream2nix. That component is effectively unmaintained AFAIK, so while reviving maintainership or migrating away from it is the better long-term solution, it would be really nice if this change didn't force that yet :) .
