From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 17:02:12 +0000
Message-ID: <573955.c6220584659@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6220584659
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I do think the arm64 support is pretty solid. We've been using it for 6 months and have no open issues that we're aware of right now with miscompilation etc.
> 
> Nice, that you've come over! That is good to know! I will try to set up an ARM64 VM to run the tests. How about ARM32 support?
> 
> While you are here @mrjbq7, I'd like your comment on the test selection in `wrapper.nix`. I picked `zealot-core-vocabs` and disabled tests that need networking or otherwise run against be build sandbox. Could the coverage be improved without becoming a constant maintenance burden?

We have not spent much time on arm32 although there are efforts to support that for Factor 0.103.  Let's see what happens.

I feel like I've missed some requested changes and I would like to make the nixOS use case more easily supported.  I spent some time on the "system-install" vs "user-install" use case and have some patches that I don't quite like yet in a branch, but again soon I hope.

Regarding testing, we have three levels of tests.

- The [Github Actions](https://github.com/factor/factor/blob/master/.github/workflows/build.yml#L71) are super slow to run due to whatever time slice VM resources thing Microsoft provides so they only do the equivalent of ``./factor -run=tools.test resource:core compiler threads io`` to smoke test the build.

- The [Mason builders](https://builds.factorcode.org/dashboard) are used to make nightly releases and only generate binaries when ALL the tests pass, which is sometimes annoying because this requires for example Postgres, Redis, Memcached, all the third-party libraries that we generally want to work out of the box.

- The [Zealot builders](https://github.com/factor/factor/tree/master/extra/zealot) are experimental "next generation of Mason" and aren't integrated but were an attempt to simplify and to allow it to test in randomized order to reduce the potential of load-order issues and other things we had been seeing in Mason.

On the topic of missing changes, @toastal had a note about ``$FACTOR_LD_SO_CACHE`` or something could you just remind me of anything you need to upstream and I'll get it in.  We can then do a Factor 0.103 before a lot of time passes if these are important.
