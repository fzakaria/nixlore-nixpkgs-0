From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Fri, 01 Aug 2025 00:47:56 +0000
Message-ID: <429880.c3141766163@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#issuecomment-3141766163
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sorry, I’ve found this somewhat frustrating too.

My hope is that this PR will fix the issues with the `sanitiseHeaderPaths` hook. I believe it is an improvement on the status quo, on the situation before I added `sanitiseHeaderPaths`, and on the maintenance burden of extending compiler‐specific patches to Clang.

I think an invertible mangling scheme with a codomain that has no overlap with actual store paths might be nice to have in general, but I can’t immediately think of one that isn’t awkward in one way or another. (Perhaps we could just insert a character between the first and second characters of the store hash.)

In this specific use case, though, I can’t think of any particular reason we’d need exact store hashes, and it seems like they’re basically an unwanted side effect. Therefore, I’d like to land this as a fix without further work on that. I also think that if we want to use such a scheme for mangled paths, it should be used consistently with the other tools we use to eliminate unwanted runtime dependencies, some of which are blunter than these changes and more likely to mangle paths that there’s genuine reason to want to map back.

I appreciate your work on debug information, am sorry for breaking it with the hook, and hope that this PR will not disrupt it in any way.
