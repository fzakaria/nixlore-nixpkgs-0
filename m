From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 01:16:55 +0000
Message-ID: <514876.c4402483335@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4402483335
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just got through all of Macaulay2's dependencies added by this PR.
> 
> Lots of suggestions, some more important than others.
> 
> Notably:
> 
>     * Please try using `autoreconfHook` where appropriate. (Unless I'm missing something this is preferred to running `autogen.sh` and friends manually.)
> 
>     * Please specify `mainProgram` where appropriate.
> 
>     * We want to be running unit tests if they are included upstream.
> 
> 
> I'll have a look at Macaulay2 proper now but I wanted to get these comments in since it's already quite a bit of feedback.

Anticipating similar changes in the `Macaulay2` derivation, I went ahead and changed the `configurePhase` to use `autoreconfHook`.  In case anyone was already working on any notes in the (large) `macaulay2/package.nix` file, I made these changes in a separate commit, but I'm ready to squash this into the first Macaulay commit whenever.  I also added a custom `installCheckPhase` because the regular `make check` is a bit much for normal builds (takes 5x as long as the rest on my machine), and this way we can still be sure that the executable will run, and users can test functionality on their own if they really want to.
