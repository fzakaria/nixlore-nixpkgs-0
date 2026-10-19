From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Mon, 19 Oct 2026 14:14:34 +0000
Message-ID: <573955.c6269333661@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6269333661
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @spacefrogg I have successfully compiled the hello CLI and the factor GUI for MacOS.

Thank you for testing.

> * I ran into issues with `codesign`, which I was able to get around by granting impure sandbox access to `"/usr/bin/codesign"` (tried including `darwin.sigtool` at first but that didn't work)

What is the use of `codesign` and does it need to run? How do other applications from Nixpkgs get built on MacOS? It can't be that they all need access to `/usr/bin/codesign`.

> * Then there was an issue in the `installPhase` trying to copy a file `libfactor.a` that wasn't in the build output, so I overrode the install phase to copy the relevant files to `$out`

I've updated the PR with the necessary changes to the `installPhase`.
 
> * Finally, I hit some permissions issues getting the vocab source into the final build, which I got around initially by `chmod`'ing stuff, but was able to do it more cleanly by compiling the vocab in with factor directly, see `mkFactorUnwrappedWithExtraVocabs`

That is exactly what should **not** be done. Can you show me the exact error instead?

> Not sure if these approahches are idiomatic in factor world but hope this is useful as validation that GUI is supported: [...]

Yes, that definitely helps!

Your approach to building the `hello-world` program is quite convoluted. The `hello-world` CLI test is readily available by building `factor-lang.tests.hello-world` (which already runs the test).
