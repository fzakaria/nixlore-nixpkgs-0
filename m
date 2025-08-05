From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.quoteArgs
Date: Tue, 05 Aug 2025 12:19:10 +0000
Message-ID: <430131.r3087993678@nixpkgs.nixlore.dev>
In-Reply-To: <430131@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131#pullrequestreview-3087993678
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a good idea. I think we should clarify the comment a little bit, stating that this can be used as an alternative to `execlineb`.

It's probably also good to add a little sanity check to `passthru.tests` that it conforms to some expected output.

Implementation looks correct to me. There is an alternative approach using `concatMap`, but what you're doing is probably better because it can enforce that the value passed to `quoteArgs` is a list.

I don't remember exactly how to deal with `arg`s that start with a space? I guess that doesn't need special treatment because the block terminator clarifies how much to strip?
