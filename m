From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Mon, 10 Nov 2025 16:26:11 +0000
Message-ID: <459416.c3512684277@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3512684277
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mirroring from matrix: my preliminary assessment is that keeping stub paths is rather desirable than undesirable

Why? All I can think of is the error I (sometimes) get when loading the stub library that I’ve loaded a stub library. Other than that, having additional RUNPATH entries means more lookups while searching for other libraries, which I don’t enjoy.

> ... and that controlling the hook order (or commutativity & associativity & idempotence of hook execution) was the right approach

I absolutely agree that hooks should have those properties wherever possible (so nearly all of them).

But that’s a very heavy lift, which is why I looked into hook re-ordering. That’s the origin of my arrayUtilities PRs (#385960) -- I saw I needed this logic for array handling in a bunch of places and wanted to have it in a single place to reduce the likelihood I messed it up.

Unfortunately, not only was that PR not accepted as it was, requiring me to remove most of the functionality I needed from it, I also ran into an old bug (I tried to resolve it in #388767) which meant that I couldn’t use any of those utility functions (which are provided by setup hooks) until *after* phases started running. As such, I had to re-order hooks in later phases within a very early phase, which feels incredibly brittle and also depends on things like hook name not changing.

And as I was doing that, I encountered *another* problem: sometimes phases are just strings, not arrays! So I’d need to be very, very careful with how I parsed and interacted with them. I generally just don’t have the patience for that kind of surgery when we absolutely should be using structured attributes and arrays everywhere, full stop.

While I agree hooks should have these properties, there’s *so much* in the way of a clean, principled implementation.

Can we just remove the stub entries for now and make an issue to fix everything else later?
