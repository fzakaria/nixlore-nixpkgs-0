From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract-21: remove
Date: Sun, 31 May 2026 18:08:22 +0000
Message-ID: <519958.c4587600942@nixpkgs.nixlore.dev>
In-Reply-To: <519958@nixpkgs.nixlore.dev>
References: <519958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519958#issuecomment-4587600942
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little research and have updated information.

> 1. someone is actually using `jextract` to generate headers for every build of their project and I recall there were breaking changes before FFM went final in JDK 22, so it might be better to make this transition more explicit.

It looks like this **is** happening. See: https://github.com/chipsalliance/chisel/blob/main/CONTRIBUTING.md#circt-converter

> 2. I suspect the number of users of `jextract-21` is really low (I may have been the only one and I am no longer using it.) So why not just make it a hard failure so `jextract-21` can be entirely removed from aliases sooner?

So that means I was wrong about no users.

Maybe we shouldn't have removed `jextract-21` but warned people who are using it, instead.

People really shouldn't be using `jextract-21` though. It's an early-access build using a preview feature (FFM/Panama) of the JDK that didn't finalize until JDK 22 and is only supported by OpenJDK in version 25 and later. So we probably did the right thing.
