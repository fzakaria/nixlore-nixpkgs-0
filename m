From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/*: remove unused let bindings
Date: Mon, 04 May 2026 13:05:13 +0000
Message-ID: <515686.c4371272996@nixpkgs.nixlore.dev>
In-Reply-To: <515686@nixpkgs.nixlore.dev>
References: <515686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515686#issuecomment-4371272996
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've always assumed there's a good reason why it's important to keep dead code around.

I could imagine forced deadnix being annoying in conjunction with forced formatting. It's plausible but improbable.
The idea being:
1. regular maintenance causes something to switch from being used or not on a regular basis. For some packages, `fetchpatch2` would be an example of this kind of change.
2. the thing (e.g. `fetchpatch2`) getting added or removed from the function arguments causes a large reindentation

For an example of reindentation, see e.g. `chromadb` in this PR.

When those phenomena combine, that could lead to unnecessary merge conflicts and worse `git blame`.

So I don't have an real world example, but "plausible but improbable" seems like something to be wary of because in a large repo, improbable could be "every Tuesday" ;)
I'd like to be wrong though.
