From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 16:46:17 +0000
Message-ID: <551152.c5243236181@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#issuecomment-5243236181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True for user-defined functions as of Nix 2.35, but in this case it should be fine, because primop calls can be made without partial-application thunks if the call site provides all the args, and the string literal is memoized right in the AST.
I *think* that leaves no unnecessary allocations.

> a percent off `nrLookups`

Not sure if that's meaningful. The lookups certainly occur, but in a primop that doesn't count them. It also needs to perform a symbol lookup.
The real gain comes from avoiding function calls. Those always allocate, and they're not entirely trivial in terms of logic e.g. formals checking, though that specifically doesn't apply here.

That said, the envs and values stats don't lie, so :cat::+1:
